import pygame, asyncio, math, random
from array import array

pygame.init()
pygame.mixer.init(44100, -16, 1)
audio_ready = pygame.mixer.get_init() is not None

async def play_note(pitch, duration=0.3):
    if audio_ready:
        rate, _, channels = pygame.mixer.get_init()
        samples = array("h")
        total = int(rate * duration)
        for i in range(total):
            wave = math.sin(2 * math.pi * pitch * i / rate)
            fade = min(1, i / max(1, rate * 0.005), (total-1-i) / max(1, rate * 0.005))
            sample = int(6000 * wave * fade)
            for _ in range(channels): samples.append(sample)
        pygame.mixer.Sound(buffer=samples.tobytes()).play()
    await asyncio.sleep(duration + 0.05)

def generate_pitches(amount):
    return [random.randint(2, 8) * 100 for _ in range(amount)]

def bubble_sort(tune):
    pass

async def main():
    tune = generate_pitches(8)
    print("🎵 Random:", tune)
    for pitch in tune: await play_note(pitch)

    await asyncio.sleep(0.6)
    bubble_sort(tune)

    print("🎼 After sort:", tune)
    for pitch in tune: await play_note(pitch)
    pygame.quit()

asyncio.run(main())
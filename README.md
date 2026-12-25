# PCM Image Transmission

This project implements a complete **pulse-code modulation (PCM)** system from scratch, combining a **MATLAB simulator** with an **Arduino Uno hardware prototype**, and uses it to transmit grayscale images over a noisy channel with a **CNN denoiser** at the receiver.

Course: CIE 337 - Communication Theory and Systems  
Institution: Zewail City of Science, Technology and Innovation  
Semester: Fall 2026  

---

## 🚀 Project Overview

The system converts an analog message or an image into a bit stream, sends it through a channel, and rebuilds it at the receiver, with and without noise.

The project is implemented across multiple components:

- PCM simulator (sampler, quantizer, encoder, decoder, reconstruction filter)
- Image transmission over an additive white Gaussian noise (AWGN) channel
- Image denoiser based on a residual CNN
- Hardware prototype on an Arduino Uno R3
- Comparison of theory, simulation and measurement

---

## 1️⃣ PCM Simulator - Core Functions

- Sampling at any rate, above or below the Nyquist rate  
- Uniform mid-rise and μ-law quantization  
- Unipolar NRZ, polar NRZ and Manchester line codes  
- Bit-averaging decoder and sinc reconstruction filter  
- Four test cases on a 10 Hz tone, all decoded with zero bit errors  

---

## 2️⃣ Image Transmission - Noise Analysis

- 128 × 128 grayscale images sent as PCM words  
- Bit error rate (BER) versus Eb/N0 for the three line codes, compared with theory  
- Image quality (PSNR) versus Eb/N0 and number of levels  
- Noiseless PSNR of 34.75 dB with 16 levels, and 29.62 dB at Eb/N0 = 6 dB with polar NRZ  

---

## 3️⃣ Image Denoiser - Residual CNN

- Four 3 × 3 convolution layers with 19,233 parameters  
- Trained on 264 noisy/clean pairs produced by the simulator  
- PSNR gain of 4.9 dB at Eb/N0 = 0 dB and 3.8 dB at 4 dB  
- Useful up to about 6 dB; above that it smooths out real details and should be disabled  

---

## 4️⃣ Hardware Prototype - Arduino Uno R3

- 4-bit PCM at 200 samples/s and 800 bit/s with a wired loopback  
- R-2R ladder DAC with an RC low-pass filter  
- Simulink model deployed to the board, with logging over USB  
- Measured DAC step of 0.316 V (ideal 0.3125 V)  
- 10 Hz tone recovered at 87% of the reference amplitude (85% predicted by the filter)  

---

## 🎥 Hardware Demo

- Short video of the prototype running, the Simulink model and the live scope display  
- Watch it on [Google Drive](https://drive.google.com/drive/folders/1fBX15GvNJsw7i-3G1hzI8N230jMeKlb5) or in the repository: [`Part2/Hardware_Video.mp4`](Part2/Hardware_Video.mp4)  

---

## 📁 Repository Structure

| Path | Content |
|---|---|
| `main.mlx` | Main live script with all simulations and results |
| `Part1/` | PCM simulator functions |
| `Image_Transmission/` | Image link functions and test images |
| `Denoiser/` | Training code and trained network |
| `Part2/` | Simulink model, Arduino sketch, Proteus schematic and demo video |
| `Project Proposal.pdf` | Project proposal |
| `Project Documentation.pdf` | Course project handout |
| `Project Report.pdf` | Full project report |

---

## ▶️ How to Run

1. Clone the repository and open its folder in MATLAB.  
2. Open `main.mlx` and run it.  
3. For the hardware, open `Part2/PCM_Uno_R3.slx`, connect the Arduino Uno by USB and select **Monitor & Tune**.  

---

## 🛠 Design Highlights

- One function per PCM block, reused in the image link  
- Theory and simulation compared for every line code  
- Same quantizer and line code principles in simulation and hardware  
- Denoiser trained on data from the simulator itself  

---

## 🛠 Tools Used

- MATLAB  
- Deep Learning Toolbox  
- Simulink with the Support Package for Arduino Hardware  
- Arduino Uno R3  
- Proteus  

---

## 📚 Dataset

- 12 standard 128 × 128 grayscale test images  
- 11 used for training and 1 (`lenna.png`) kept for testing  

---

## 📚 References

- Zhang et al., *Beyond a Gaussian Denoiser: Residual Learning of Deep CNN for Image Denoising*  
- *CIE 337* Course Materials  
- Arduino Uno Rev3 documentation  
- MathWorks, *Simulink Support Package for Arduino Hardware*  

---

## 👨‍💻 Authors

- Mohammed Soliman  
- Anas Refaei  

---

## 📄 License

This project is licensed under the [Creative Commons Attribution 4.0 International License (CC BY 4.0)](LICENSE). The course handout and the standard test images remain the property of their respective owners.

---

## 📌 Key Takeaway

This project demonstrates how a PCM system behaves from theory to working hardware: quantization limits the image quality on a good channel, bit errors dominate on a noisy one, and a small neural network can recover part of the loss at low Eb/N0.

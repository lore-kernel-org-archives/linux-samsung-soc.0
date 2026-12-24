Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.180.250.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124851;
	b=qamTDJFT+r75mN8Z5qOFqjHtWdE/56RQmXzG78L+M3GwoOYwohIf45cAWABVNieQow9u
	 aOhpTMHbfg9mnYmsE6YqSwHYrMgu/uRkAT8koLFICHfUUp3RRbfAsqThc5Yf5bNlkFqLU
	 UEPymfttavQIY9/fMmnuwb6gQw+8zcYoiJlorvVSOiiWhS5WMmZo91sI58tN8X45Ohhmp
	 d0TqujqIg0EA1H9ATPLxZ8MQSSd3cUQoImbD5SWzDPm0m8MolQuKmjaxc6m8PBBp+oq3b
	 gRlGa59kl+2cckF2JjAK5csJXzj3nKiK5xHPhUTwCJ82m2FcWJdJwB3xpnswRo0CXrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124851;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=uRc8DywraIwTdakKDoy+JPUFCtwJHdsEwahpcdhMbJM=;
	b=ou/ut3jY7WARXKel2BUc5p+dt8Q2AIwNX+jNNYxOYMUv5EdSq9hfdgw5NzJHSCfYfe6M
	 KBnHtu7q29dYySUHMkKYxeva4Irlnv1JhJtb7DZXsARUmQjNtyRatgVnxcapaw//ZZd9R
	 LHIiIe/Scqpf0HZ6hZGcjzWjhXgAUT1BKO+rJrKw2eNEpjIsNBtvWvWf1tdXrIxMhOP1P
	 K0xWG8Cf8b93lxo9R5qXw3QggVFUrpMr6NZmLQM9PXA8zZtSYLLN/Da//NYOLGNuQBgMp
	 omnDHJrvPDHNeekiQQKr7zkBRLoqq8nwlX15rAfiK2a8NITnMlXgxQ9Ihka8M5lLOzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyl.ro;
	spf=pass smtp.mailfrom=nyl.ro;
	dkim=pass header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=hFmh+NEH;
	arc=none smtp.remote-ip=81.180.250.69
Received: from nyl.ro (nyl.ro [81.180.250.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40514606A31A;
	Thu, 24 Dec 2026 15:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40514606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyl.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyl.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=hFmh+NEH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=uRc8DywraIwTdakKDoy+JPUFCtwJHdsEwahpcdhMbJM=; b=hFmh+NEHj/JYZay4oJ29hKlx9i
	Z/6sc+4JxSAw23A8I6deKl3rahJ8TVZWKqQaKdzyytSG3uwVh8TRDyA6xgWVnbkC2ZdCUb466u6V8
	BUDelVq26BanDfQudAv8LbDWlIy0YmhcrABEdEYVmpnwBuWyN5JJpTEzP0pJbdNKg7oByKFpSth5P
	+vD/YyyA1SA5GD+fNdRJygMJDrtHlQZZp3cHT8TUq8N3x25INNFMJ00Bl9W1bElUZnVFbgE7Z7a/s
	wxVNZgtPgbySQH1EhWO5uppxo/0kMC6DGyMI3jAcICXfDZvjvM+/AJpQPHeTmfCU/de+MYQRkH/WQ
	Phi6Tiyg==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPa-0000000C5PV-3PiQ;
	Thu, 24 Dec 2026 17:07:21 +0200
From: Nitescu Ion Laurentiu <me@nyl.ro>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Tomasz Figa <tomasz.figa@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nitescu Ion Laurentiu <me@nyl.ro>
Subject: [PATCH 0/6] arm64: dts: exynos: add initial Exynos2400 and Galaxy S24 (e1s) support
Date: Thu, 24 Dec 2026 17:06:45 +0200
Message-ID: <cover.1798121855.git.me@nyl.ro>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - srv.nyl.ro
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - nyl.ro
X-Get-Message-Sender-Via: srv.nyl.ro: authenticated_id: me@nyl.ro
X-Authenticated-Sender: srv.nyl.ro: me@nyl.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 

This series adds minimal upstream support for the Samsung Exynos2400 SoC
and the Samsung Galaxy S24 (SM-S921B, e1s).

Patches 1-3 add the device tree binding compatibles for the SoC/board,
PMU, pin controllers and wakeup interrupt controllers. Patch 4 adds the
ten Exynos2400 pin controller bank definitions to pinctrl-samsung (with
only eint_wkup_init registered on the wakeup-only ALIVE, CMGP and
CHUBVTS controllers). Patches 5-6 add the minimal SoC and board device
trees: CPUs, PSCI, GICv3, architectural timer (with clock-frequency as
the stock Samsung bootloader does not configure CNTFRQ_EL0), PMU with
syscon poweroff and reboot, ten pin controllers, memory layout, firmware
reserved-memory regions (including el2_code at 0xc1400000), ramoops,
simple-framebuffer, and gpio-keys (Volume Up and Hall sensor).

Clocks (CMU), USI/UART/I2C/SPI, ACPM/ESCA firmware, DVFS, thermal (TMU),
UFS, USB, display, GPU, audio, Wi-Fi/BT, and modem support are
intentionally deferred to follow-up series.

Validation run against linux-next (next-20261208, 9506959bd8b3):
- yamllint on the four modified YAML bindings: OK
- dt-doc-validate on the four modified YAML bindings: OK
- dt_binding_check on the four modified YAML bindings: OK
- dt-check-style --mode strict on the three DTS files: OK
- make W=1 CHECK_DTBS=y exynos/exynos2400-e1s.dtb: OK
- dt-validate -m on exynos2400-e1s.dtb: OK
- make W=1 pinctrl-exynos-arm64.o pinctrl-samsung.o: OK
- checkpatch.pl --strict (with spdxcheck.py): 0 errors (patches 1-4
  clean; patches 5-6 only report the standard MAINTAINERS reminder for
  new DTS files)

Hardware testing on Samsung Galaxy S24 (SM-S921B):
- Booted this exact tree (chainloaded via U-Boot passing the unmodified
  exynos2400-e1s.dtb built without -@ and without downstream S-Boot
  overlay stubs) with cmdline:
  maxcpus=1 id_aa64mmfr1.vh=0 rdinit=/nonexistent panic=5
  ignore_loglevel loglevel=8 printk.time=1 arm64.nomte
  clk_ignore_unused pd_ignore_unused nowatchdog console=tty0
- The device cleanly reached init, panicked on the missing /nonexistent,
  and rebooted via exynos-pmu / syscon-reboot every ~5-8 seconds as
  timed by arm,armv8-timer.
- Note: secondary CPUs currently require maxcpus=1 on unmodified
  mainline because Samsung EL3 enters secondary CPUs at EL2 with
  SCR_EL3.HXEn=0, causing SYS_HCRX_EL2 writes in el2_setup to trap.

Tool assistance disclosure (per Documentation/process/generated-content.rst):
- Antigravity (Google Gemini AI coding assistant) was used to help carve
  out this minimal Series 1 from the downstream bring-up tree, align
  bindings and DTS files with dt-schema and dt-check-style rules, draft
  commit messages and this cover letter, and run build/validation checks.
- All patches were reviewed and hardware-tested on a Samsung Galaxy S24
  (SM-S921B/DS) by the submitter.

Nitescu Ion Laurentiu (6):
  dt-bindings: arm: samsung: add Exynos2400 and Galaxy S24 (e1s)
  dt-bindings: soc: samsung: exynos-pmu: add Exynos2400 compatible
  dt-bindings: pinctrl: samsung: add Exynos2400 compatible
  pinctrl: samsung: add Exynos2400 pin controller support
  arm64: dts: exynos: add initial support for Exynos2400 SoC
  arm64: dts: exynos: add initial support for Samsung Galaxy S24 (e1s)

 .../bindings/arm/samsung/samsung-boards.yaml  |   6 +
 .../samsung,pinctrl-wakeup-interrupt.yaml     |   1 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |   1 +
 .../bindings/soc/samsung/exynos-pmu.yaml      |   1 +
 arch/arm64/boot/dts/exynos/Makefile           |   1 +
 arch/arm64/boot/dts/exynos/exynos2400-e1s.dts | 198 +++++
 .../boot/dts/exynos/exynos2400-pinctrl.dtsi   | 735 ++++++++++++++++++
 arch/arm64/boot/dts/exynos/exynos2400.dtsi    | 329 ++++++++
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 179 +++++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |   2 +
 drivers/pinctrl/samsung/pinctrl-samsung.h     |   1 +
 11 files changed, 1454 insertions(+)
 create mode 100644 arch/arm64/boot/dts/exynos/exynos2400-e1s.dts
 create mode 100644 arch/arm64/boot/dts/exynos/exynos2400-pinctrl.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/exynos2400.dtsi

-- 
2.56.1


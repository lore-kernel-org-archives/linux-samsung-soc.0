Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929375;
	b=BON2tt7USTen7vktN9ob26yyzyoqKz0d3xVG7sJTQ31L+LJm//Od2oVEHTEi/NOkq5jH
	 YiTfN1brFMU5ejuRoRNswC2qHGGsGiDPv3WNAYakEzQ2LU5nkSXhSQy27XoG1q16YFspg
	 5FVzDDKpzkmTgZUJfza3BJLw0aggxSbifHYxVgHGNgy09qwp5ehajp5yD06g/ZqLnBzSs
	 sLgytOlVfICPXrfChEnZax0e9XduV1YG4xpTbTdZI2AhfhIcElBPx+a9aUlcVkZfE4r4H
	 dN3+QMOhTmdGZTwUw1u8gDNlSDEYmp1Z82GMeacQZ1yeGiRrwbXLRqvnXZXLpiFMymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929375;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=BuEP2G3rbM9F5bGdSaqswjZ7W2FE+PycFE2ntCehBAE=;
	b=bt9TcvwHzfsWR/0qHzAttUU/5xiWOZhlID8wlzkmOhPZ/3aXqaEDhKSfMgFwN07skyVL
	 X7IPzHyxOc97w4bIzuvE8GnJjwrBVHD09u+diqvPJzH76REnXeUTxSHmLWgXpU8bgh09u
	 V2Z3NnEjfbjlAMDubdP1xUnYv1xyCZB+kZgD/cyKOyQDJgKBPFnJJN7RgKyhabjfz4t57
	 6zQkYzmxYRVoXmZspW56R0DqDyw+7EcaQ9WF2mRojvGWpDqIT3z6nFHU/F8PkhK/jjcme
	 HcVkmfCx/qzJ9OWgK3/TANlbwVrKCEMwBhrCO5OzwlRAGZeR5IyVx8PmFGOOH7CdDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=nSDsUMbq;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BCC606A336;
	Tue, 22 Dec 2026 08:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BCC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=nSDsUMbq
Received: from abreu.molgen.mpg.de (g421.RadioFreeInternet.molgen.mpg.de [141.14.13.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id DA61B4C5E4F5A8;
	Tue, 22 Dec 2026 09:48:42 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Sam Protsenko <semen.protsenko@linaro.org>,
	David Virag <virag.david003@gmail.com>
Cc: Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	Sam Protsenko <joe.skb7@gmail.com>,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [PATCH] arm64: dts: exynos: exynos7885: Use SPI 16 as ALIVE wakeup interrupt
Date: Tue, 22 Dec 2026 09:48:20 +0100
Message-ID: <20261222084822.92042-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797929323; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=BuEP2G3rbM9F5bGdSaqswjZ7W2FE+PycFE2ntCehBAE=; 
	b=nSDsUMbqi2ZYkyQL4VV9BYEZUObXSjCotDgFLfIrgrJ2bBhYfBXh4rPnKO3AiBIZutvmCpH7g2v2
	Ws93QyXIzPWrdNfA/ib4CfEMlp42rHyCFhjOhxv+tnNpyaS5Dl5LVkWyAVefIj0Mrth5KslgiJs3Kh
	G7I3wQBvFFytQJaecAc6CpY/Ha04z95BudHgs+jp2CHuPY1ow/lwhMNkAxb1btl0dXHpGvY8HogbM6
	gkeU2WwPGXHStnB5vHO0mJRddzGTv7/e2m6rkkxEcoGvMFzWKCq0TcC9q4HXdvqA54NMWz8kFg0S9C
	9PIyLYKqJLffBUtQA9g/fUu4C51/oP+g==

The external interrupts of the ALIVE banks that have no interrupt per
pin, gpa2 and gpq0, share one wakeup interrupt. The device tree gives it
as SPI 130, which is also the interrupt of the DISPAUD pin controller,
but the vendor device tree of the Galaxy Tab A 10.1 (2019, SM-T510) [1],
as also read on the device, has SPI 16:

    $ cd /proc/device-tree/pinctrl@11CB0000/wakeup-interrupt-controller
    $ xxd interrupts  # cells: 0 = GIC_SPI, 0x10 = SPI 16, 0 = type
    00000000: 0000 0000 0000 0010 0000 0000            ............

SPI 16 follows the interrupts of gpa0 (SPI 0 to 7) and gpa1 (SPI 8 to
15), and Exynos5433, Exynos7, Exynos7870 and Exynos8895 use it as well.

With SPI 130, no interrupt of a gpa2 or gpq0 pin arrives. On the SM-T510,
with a board device tree that is not upstream yet, the interrupt of the
S2MPU08 PMIC on gpa2-0 never fired for an RTC alarm; with SPI 16 it
does. No board in the tree uses an interrupt of these banks yet.

The sm-t510-ubuntu project found and fixed the same independently [2].

[1]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts#L648-L653
     "Vendor kernel source, arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts"
    
[2]: https://github.com/chelovechishee/sm-t510-ubuntu/blob/e7c7d61858461500ea708aba72e2315828d6dd55/mainline/patches/0036-arm64-dts-exynos7885-the-ALIVE-wakeup-EINT-mux-is-SP.patch
     "sm-t510-ubuntu, patch 0036"
    
Fixes: 06874015327b ("arm64: dts: exynos: Add initial device tree support for Exynos7885 SoC")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Developed with Claude Code (claude-opus-5-5): found by the tool while
    testing the S2MPU08 RTC alarm on the SM-T510; the vendor DT value was
    read on the device. Tested on the SM-T510 with board patches that are
    not upstream yet: with SPI 16 the PMIC interrupt (gpa2-0) and the fuel
    gauge interrupt (gpa2-4) arrive; with SPI 130 they never do.

 arch/arm64/boot/dts/exynos/exynos7885.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
index 6b994b487107e..33075eb98c99e 100644
--- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
@@ -273,7 +273,7 @@ wakeup-interrupt-controller {
 				compatible = "samsung,exynos7885-wakeup-eint",
 					     "samsung,exynos7-wakeup-eint";
 				interrupt-parent = <&gic>;
-				interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+				interrupts = <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH>;
 			};
 		};
 

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1


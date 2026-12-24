Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.180.250.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124852;
	b=Ujd8c7y0uS8GcV5p49RRsEDFPT2c8yAUtEXRghGm0yDtXtkmR7CC2cjZ1mS42tsrw0dx
	 499U3sIK59Bt/4hsykt/E6hrSiuNfJjQwov1f+Dx8yr1a8i+wRMUnvnEg7eWab5ys0+6i
	 P84XZawBsMWcuIYZPED5qPuER8f9nNhJAi5x3OrrDpkLlx/+gor+HL8bN4a2GxXVunsON
	 LmYa8KpeCnaLbUpwiXsQ1Nd7xj4ALwcpzePdQjnMlUEdabUHSTYGYYUYDU018P0F0tNz8
	 VFd2mvQaGiucKrH/bacviwiXim+tV2iPPi/Wo1M0JUnLxFVhOh4TOlX88d9c2zL4eHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124852;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=lSIKXUJ0yim/HRabxASWcfMDLMlVJkJDr3wS6znSXa0=;
	b=G+jnlOHqIl8rxCm8ZVRtzNwaR0CYXow5VXDBZh6jk7wSv7vURKO52u7+mJm0UVVhyB1u
	 MsHRsNjR1Q2YqDTQd1j3Gvrt+W428D1deXMjlwSK7/kNbuY46nQTdOPEabUOaYM3kMqBy
	 VKEPFph4nJrGglc7VAOrcsqCMEhsWIfer1YU3+GwdX4RVfUwP7A+aSyzEXSP2K54Ls0Vl
	 GnOZJuNdJlXv0P1x/vL0cmrVaaGFq+0q8rKNNS5Bgqt7TESv5uVk+d6O44z9OApqjgCO6
	 VTmkwbtGeAWPh3UYnfe+VF2byB69qFdC+7TuUsLKfFPHNrQzwG0OE2kNG2exACog7Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyl.ro;
	spf=pass smtp.mailfrom=nyl.ro;
	dkim=pass header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=W7sxNyYD;
	arc=none smtp.remote-ip=81.180.250.69
Received: from nyl.ro (nyl.ro [81.180.250.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44197606A68E;
	Thu, 24 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44197606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyl.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyl.ro
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=W7sxNyYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=lSIKXUJ0yim/HRabxASWcfMDLMlVJkJDr3wS6znSXa0=; b=W7sxNyYD70NfwqA6uwPm/Df+b8
	+SdcJpO5lucz/f0FQ6n8yuDqaFs6ZwplunH7i9lLU3DbZ6UoSoeoP1N6bXa9vR6ihDIiroHqoQNpA
	1ntuudWdxKBYFaEComnTt5BqpSgxVzIgOy1zB76Cof1H8aqhVqKOI7/u3evjUCm8KTZrJ9hXxqAy4
	hRyFiEvNsCDkaVNtcW20XboIuVJFJ9X88DQJetEWug89bZNXSEMAoXumJNsXuJI1CHFb09Kh8cL9e
	ptCMf0TmRo31kqwQ8QReWVKpBR/MXMufjRNaC7LOqxYIb39mPqfJuDkjxxd3gvryKfjyiZHwrSLJr
	eHR8fYMg==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPe-0000000C5PV-1YfT;
	Thu, 24 Dec 2026 17:07:24 +0200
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
Subject: [PATCH 4/6] pinctrl: samsung: add Exynos2400 pin controller support
Date: Thu, 24 Dec 2026 17:06:49 +0200
Message-ID: <685fe160c2906fc1c209fc27f6ea67edc56c50a8.1798121855.git.me@nyl.ro>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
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

Add pin bank definitions and match data for the ten Exynos2400 pin
controllers (ALIVE, CMGP, HSI1, UFS, HSI1UFS, PERIC0, PERIC1, PERIC2,
VTS and CHUBVTS).

The ALIVE, CMGP and CHUBVTS controllers contain only wakeup-capable
(EINTW) and non-interrupt banks, so register only eint_wkup_init on
them.

Signed-off-by: Nitescu Ion Laurentiu <me@nyl.ro>
---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 179 ++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |   2 +
 drivers/pinctrl/samsung/pinctrl-samsung.h     |   1 +
 3 files changed, 182 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
index 3983979631c9..379206e7132f 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos-arm64.c
@@ -256,6 +256,185 @@ const struct samsung_pinctrl_of_match_data exynos2200_of_data __initconst = {
 	.num_ctrl	= ARRAY_SIZE(exynos2200_pin_ctrl),
 };
 
+/* pin banks of exynos2400 pin-controller - ALIVE */
+static const struct samsung_pin_bank_data exynos2400_pin_banks0[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTW(8, 0x000, "gpa0", 0x00),
+	EXYNOS850_PIN_BANK_EINTW(8, 0x020, "gpa1", 0x04),
+	EXYNOS850_PIN_BANK_EINTW(8, 0x040, "gpa2", 0x08),
+	EXYNOS850_PIN_BANK_EINTW(8, 0x060, "gpa3", 0x0c),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x080, "gpa4", 0x10),
+	EXYNOS_PIN_BANK_EINTN(2, 0x0a0, "gpq1"),
+	EXYNOS_PIN_BANK_EINTN(1, 0x0c0, "gpq2"),
+	EXYNOS_PIN_BANK_EINTN(2, 0x0e0, "gpq3"),
+};
+
+/* pin banks of exynos2400 pin-controller - CMGP */
+static const struct samsung_pin_bank_data exynos2400_pin_banks1[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTW(2, 0x000, "gpm0", 0x00),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x020, "gpm1", 0x04),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x040, "gpm2", 0x08),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x060, "gpm3", 0x0c),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x080, "gpm4", 0x10),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x0a0, "gpm5", 0x14),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x0c0, "gpm6", 0x18),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x0e0, "gpm7", 0x1c),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x100, "gpm8", 0x20),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x120, "gpm9", 0x24),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x140, "gpm10", 0x28),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x160, "gpm11", 0x2c),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x180, "gpm12", 0x30),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x1a0, "gpm13", 0x34),
+	EXYNOS850_PIN_BANK_EINTW(1, 0x1c0, "gpm15", 0x38),
+	EXYNOS850_PIN_BANK_EINTW(1, 0x1e0, "gpm16", 0x3c),
+	EXYNOS850_PIN_BANK_EINTW(1, 0x200, "gpm17", 0x40),
+	EXYNOS850_PIN_BANK_EINTW(2, 0x220, "gpm18", 0x44),
+	EXYNOS_PIN_BANK_EINTN(4, 0x240, "gpq0"),
+	EXYNOS850_PIN_BANK_EINTW(1, 0x260, "gpm14", 0x48),
+	EXYNOS850_PIN_BANK_EINTW(1, 0x280, "gpm20", 0x4c),
+	EXYNOS850_PIN_BANK_EINTW(1, 0x2a0, "gpm21", 0x50),
+	EXYNOS850_PIN_BANK_EINTW(1, 0x2c0, "gpm22", 0x54),
+};
+
+/* pin banks of exynos2400 pin-controller - HSI1 */
+static const struct samsung_pin_bank_data exynos2400_pin_banks2[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTG(2, 0x000, "gpf0", 0x00),
+};
+
+/* pin banks of exynos2400 pin-controller - UFS */
+static const struct samsung_pin_bank_data exynos2400_pin_banks3[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTG(7, 0x000, "gpf1", 0x00),
+};
+
+/* pin banks of exynos2400 pin-controller - HSI1UFS */
+static const struct samsung_pin_bank_data exynos2400_pin_banks4[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTG(2, 0x000, "gpf2", 0x00),
+};
+
+/* pin banks of exynos2400 pin-controller - PERIC0 */
+static const struct samsung_pin_bank_data exynos2400_pin_banks5[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTG(4, 0x000, "gpp4", 0x00),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x020, "gpc0", 0x04),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x040, "gpc1", 0x08),
+	EXYNOS850_PIN_BANK_EINTG(3, 0x060, "gpg0", 0x0c),
+	EXYNOS850_PIN_BANK_EINTG(7, 0x080, "gpg1", 0x10),
+};
+
+/* pin banks of exynos2400 pin-controller - PERIC1 */
+static const struct samsung_pin_bank_data exynos2400_pin_banks6[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTG(4, 0x000, "gpp10", 0x00),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x020, "gpc2", 0x04),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x040, "gpc4", 0x08),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x060, "gpc5", 0x0c),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x080, "gpg2", 0x10),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x0a0, "gpp7", 0x14),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x0c0, "gpp8", 0x18),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x0e0, "gpp9", 0x1c),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x100, "gpc10", 0x20),
+};
+
+/* pin banks of exynos2400 pin-controller - PERIC2 */
+static const struct samsung_pin_bank_data exynos2400_pin_banks7[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTG(4, 0x000, "gpb0", 0x00),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x020, "gpb1", 0x04),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x040, "gpb2", 0x08),
+	EXYNOS850_PIN_BANK_EINTG(1, 0x060, "gpb3", 0x0c),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x080, "gpp0", 0x10),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x0a0, "gpp1", 0x14),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x0c0, "gpp2", 0x18),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x0e0, "gpp3", 0x1c),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x100, "gpp5", 0x20),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x120, "gpp6", 0x24),
+	EXYNOS850_PIN_BANK_EINTG(4, 0x140, "gpp11", 0x28),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x160, "gpc3", 0x2c),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x180, "gpc6", 0x30),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x1a0, "gpc7", 0x34),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x1c0, "gpc8", 0x38),
+	EXYNOS850_PIN_BANK_EINTG(2, 0x1e0, "gpc9", 0x3c),
+	EXYNOS850_PIN_BANK_EINTG(1, 0x200, "gpg3", 0x40),
+};
+
+/* pin banks of exynos2400 pin-controller - VTS */
+static const struct samsung_pin_bank_data exynos2400_pin_banks8[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTG(7, 0x000, "gpv0", 0x00),
+};
+
+/* pin banks of exynos2400 pin-controller - CHUBVTS */
+static const struct samsung_pin_bank_data exynos2400_pin_banks9[] __initconst = {
+	EXYNOS850_PIN_BANK_EINTW(4, 0x000, "gph0", 0x00),
+	EXYNOS850_PIN_BANK_EINTW(4, 0x020, "gph1", 0x04),
+	EXYNOS850_PIN_BANK_EINTW(4, 0x040, "gph2", 0x08),
+	EXYNOS850_PIN_BANK_EINTW(4, 0x060, "gph3", 0x0c),
+	EXYNOS850_PIN_BANK_EINTW(4, 0x080, "gph6", 0x10),
+	EXYNOS850_PIN_BANK_EINTW(7, 0x0a0, "gph7", 0x14),
+	EXYNOS850_PIN_BANK_EINTW(4, 0x0c0, "gpb5", 0x18),
+};
+
+static const struct samsung_pin_ctrl exynos2400_pin_ctrl[] = {
+	{
+		.pin_banks	= exynos2400_pin_banks0,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks0),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	}, {
+		.pin_banks	= exynos2400_pin_banks1,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks1),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	}, {
+		.pin_banks	= exynos2400_pin_banks2,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks2),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	}, {
+		.pin_banks	= exynos2400_pin_banks3,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks3),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	}, {
+		.pin_banks	= exynos2400_pin_banks4,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks4),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	}, {
+		.pin_banks	= exynos2400_pin_banks5,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks5),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	}, {
+		.pin_banks	= exynos2400_pin_banks6,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks6),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	}, {
+		.pin_banks	= exynos2400_pin_banks7,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks7),
+		.eint_gpio_init = exynos_eint_gpio_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	}, {
+		.pin_banks	= exynos2400_pin_banks8,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks8),
+	}, {
+		.pin_banks	= exynos2400_pin_banks9,
+		.nr_banks	= ARRAY_SIZE(exynos2400_pin_banks9),
+		.eint_wkup_init = exynos_eint_wkup_init,
+		.suspend	= exynos_pinctrl_suspend,
+		.resume		= exynos_pinctrl_resume,
+	},
+};
+
+const struct samsung_pinctrl_of_match_data exynos2400_of_data __initconst = {
+	.ctrl		= exynos2400_pin_ctrl,
+	.num_ctrl	= ARRAY_SIZE(exynos2400_pin_ctrl),
+};
+
 /* pin banks of exynos5433 pin-controller - ALIVE */
 static const struct samsung_pin_bank_data exynos5433_pin_banks0[] __initconst = {
 	/* Must start with EINTG banks, ordered by EINT group number. */
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 16980f4ef3b1..713d4d1dc46e 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -1396,6 +1396,8 @@ static const struct of_device_id samsung_pinctrl_dt_match[] = {
 		.data = &gs101_of_data },
 	{ .compatible = "samsung,exynos2200-pinctrl",
 		.data = &exynos2200_of_data },
+	{ .compatible = "samsung,exynos2400-pinctrl",
+		.data = &exynos2400_of_data },
 	{ .compatible = "samsung,exynos5433-pinctrl",
 		.data = &exynos5433_of_data },
 	{ .compatible = "samsung,exynos5515-pinctrl",
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 5390c6d1d7a5..23cc044b901b 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -382,6 +382,7 @@ struct samsung_pmx_func {
 extern const struct samsung_pinctrl_of_match_data artpec8_of_data;
 extern const struct samsung_pinctrl_of_match_data artpec9_of_data;
 extern const struct samsung_pinctrl_of_match_data exynos2200_of_data;
+extern const struct samsung_pinctrl_of_match_data exynos2400_of_data;
 extern const struct samsung_pinctrl_of_match_data exynos3250_of_data;
 extern const struct samsung_pinctrl_of_match_data exynos4210_of_data;
 extern const struct samsung_pinctrl_of_match_data exynos4x12_of_data;
-- 
2.56.1


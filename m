Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075884;
	b=NUtKMw/PdWGOKHB16GfgGAM+dIU6pCGAb6rSKcZaayzKc3dlK47aamWdXsA1DAi66QOW
	 jprNOds6OrkAnYKrZowZMT9YHLrTvV+yRjKMSiCMdUmrRNpPFdEwqsXJtbxfD5QDPHVaL
	 B4b1lhA3tNo+vphB517qn+XTNUFsky8Kj/dbV+Jbgoyyr3gJaCrur6TB5cnxuyDK9Q5DY
	 XMxz7VmYFfPSvFpN9v6OvWBE8no8COTPgEjKrcmm8lTNTHCuipMjL3eR+TpLk2oHtzU3S
	 Zs66SivhvrmYtpSX8t314tXoGqqPCAJLvDDkb1MRAFESfpySM1aMV+aJmX9lHFDIUPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
	b=Z517q/sWpdb2Ph57XfdK4l2Qp1X5BUzXgdcNmkkIAkgnc6kZmIv+tO4nPZHH4wf7+rfd
	 CNNXo2KMGoY4DSA8UilRoEPuJEo7yRg9ECEYwWmV8tlt6SKRG1x2Dn2Q7k8YoRxvVtMXi
	 sJTIAZtygqqpaEEL0dNpH3je+XRE5WS/cm/ivru7IRICQGtSdJU3UqcEKL6q3UQDEdIb9
	 lBL8KmRSZ1y/wSeHxDUAQHH7lO6xR7ZFLkV1NaHx9NT2HmixBdF9QXLzSMqsky+bzM4fM
	 +mpFUqCT/0IPGtq6GE2m7bSkOBhqmZvpXrIqJP0PK2UkueUUTxTiZNVgkyR4+BYqdGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0LmnbzR;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD09606A685
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD09606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0LmnbzR
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8665b74fb4fso1389004a34.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075883; x=1798680683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=H0LmnbzRalQLD00Cal0o22CMgVoiC23tWbtuC5xpub2T2YeKtVSoe+ogHIC7CRxKB9
         SMk8oOEbIVLDfynUU7L4m/0PGWG/bOoST5BlexI1EAdTthfynYrfhtkz5rL5CECXtBFc
         azThgj4TOqYSYFqbTygkKpD43Q+tYyf2LnYkqQTRZdhta56SPCGjatVwkB6QeOTDtyME
         jyXAQhZ+foTw7sL+01a5ZSj7YPR2GG8Gei/z0vB9vIs38ur8fRXpUJMmtmWgFD2bQcui
         wlXmXf5a24xyjI5fohjTYOhlpxHE103wNEKuPKLHtHecuwqOx27svBkfEgaePFb43NtF
         xGKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075883; x=1798680683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzgWRtWjsnbq77SIeigTYnbNAdVHuti2IewqELwlkMg=;
        b=IDWor0H/aSGQwwH9hkrLCrjLjKMqym5Paerg5lxJXv+mnafu8wkCFcck+kx0g0wsLq
         E+ArpfnK5KNLMCIBYJn00HhY4y1Ss9aOLSiTebwZqCMdTN5jwwLTfLxgTbkzaSn/3c7o
         7qJ9MLNDi6XrVw4R7rSWX907Mmt26s2oDPKsx7lfwLC7pAyIHpZ8+5S4ha3ylYMyvM7P
         bAcES4z7a8V045cNNtCjER1QOSEYItSI2WYHbgI6MWIye5L1mez1VCTZ8nYqOBv3DC+A
         +3u9M8LbJ+z+n83FapHUdkC6xn0E1kLfHrftbGpGFG+9POLlYauk+mx2s2eg/FW+FWOU
         l1QQ==
X-Forwarded-Encrypted: i=1; AL+hErGQbIzP+VMufohczf2OM1V0TBu/FmS5JJiDUvlMhJc/Q4YKqmtyg7kgZ8dotAUO8NR3BCP3MiPoSF+u3HL/6XTa4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnC2FBBbeKgez/rbn20kuyvwyfNnO6i2Dc/ZwTUZ530Q9HNCVa
	YwawBLumbotePUsODu/wNY02Vn5Q9kj+NpJw1KcAr1q8NklmjSVgSFfN
X-Gm-Gg: AZFdTZfnZ412OR/Wo5kmn2URcUAweys0zEKLr16X3JtgHTMRew0RsE4HyxXpjmLuQNa
	O3hijAxixt5hApjckai9Lq/x9SSH4GAbEGzMkDrDwImsC9Hb9zgZMKhXaA+95x7l8mYg/s/Lh4u
	i7EBH3QlHeUeiEQMYQ8VoU03+ZHIOGhpqT3jVmcccozYOrtc8XQ9QNOIuiuiLh73ACb1Nk97k7d
	Sxqbq6mPVQDTgrC4jGQt2AwaPcQiIPN9yoW+JjrIUu620/AoKLPfxCh7uqK7XO55FN6MKyt3o18
	5z7dNAqZPOUlO/F59GhuwcgRX4WwOVfIsxV2LDJNa0ZLOV1KZk6hkocjaRnciol/J5dVVLSX9K1
	YprHsqEYPtjSPG3A+3lUUBYITA7i5VngYBIxAuia1GJA1IZrgqBib91m6WJu2Jo3oW0iq2dJ+5N
	qDfHTbF4gwQhGiaGr1OUGDdJK7dro4sRvlKcBTm45/KdLWjJfMklLYaZ/sAuJFSwHeJf9fwGV7y
	tvRJB13BTWm7xdMZeuXAJVwvblFR/rwsgSMCyyDxGwaazTdIDdwP0/l5nmBx1JbNYLkn/wt6q3i
	cndXjczYzDmfCW1Nu7tMnYr4WpVLK7hCxcEWyJSmuoMCa6CLHeBDo4oYPPSSXU0gchHldYZR7QJ
	CEpiV9U5fV2GaBcoWSmmbXqc0tIjA+bljU9pxdY2IoTu81ZWhaOZIENBO4tMP5SBkKDbo4K3Xyw
	6R/IgV26Vfd7XVbA==
X-Received: by 2002:a05:6820:6ad0:b0:726:f21d:d307 with SMTP id 006d021491bc7-73ac6d376b2mr5932908eaf.59.1798075883042;
        Wed, 23 Dec 2026 17:31:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:22 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 04/12] clocksource/drivers/imx-tpm: Release the clock when timer_of_init() fails
Date: Thu, 24 Dec 2026 01:30:20 +0000
Message-ID: <20261224013057.3518964-18-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

tpm_timer_init() enables the ipg clock before timer_of_init(). When that
fails, it returns with the clock enabled and referenced.

Disable and put the clock.

Fixes: 3825603a8076 ("clocksource/drivers/timer-imx-tpm: Convert the driver to timer-of")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-imx-tpm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-imx-tpm.c b/drivers/clocksource/timer-imx-tpm.c
index 92c025b70eb6..78f9ee161deb 100644
--- a/drivers/clocksource/timer-imx-tpm.c
+++ b/drivers/clocksource/timer-imx-tpm.c
@@ -199,8 +199,11 @@ static int __init tpm_timer_init(struct device_node *np)
 	}
 
 	ret = timer_of_init(np, &to_tpm);
-	if (ret)
+	if (ret) {
+		clk_disable_unprepare(ipg);
+		clk_put(ipg);
 		return ret;
+	}
 
 	timer_base = timer_of_base(&to_tpm);
 
-- 
2.56.1


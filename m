Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575995;
	b=KI/h3zgcUTVVO7t9g8cqPb/saHNb7tbsYivKd6ERYVMbgCQFusyO4YeG6dl5IHSGcsrW
	 UMAJ67aNp7vaR1TckQ9Y5T3v4fXJQZLiV5D85M/TCqMDEPP15b79Osr81runPl9aVBfo8
	 nwY9g1D8I72/3JexiWetVtbttVY6usQQfbI5tmvT7+93wlQ/8bCcwHCYnW08Qic+WgTNd
	 +XttZSygiC/gq95DcUV7k4a5Fob8omEn0XapiIMFamYXeMGR3g4+ZGobDT2FkfwxR794b
	 uAcEAPU5DugX7X2/d/jhQAi0RvUU9Ey7mx1PsAW2Xq3+FSS5Jpf3oDjal7enhv7LuEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
	b=y2UubG0OixOfGqQt+yTZSr1pFwd1FAVOULYUeB0Z86/OSW24+Qmz2esatXA+GXVFGguG
	 7epnXbm8TsPWRhntnVMhkWRjYZtgezWZdigVnj3LLulNcSdI9jAeQlBn14b+bXyf6/oWP
	 1V4OBZFRViGcsz8oidkKre9Rvi1l0RMHy0MDbrv2sLcg6xuabSwZzYPrynCC1XRiYU1+L
	 g1sjOb+ChXZ/d8uPV1rutDBcWPIBZqJy4KGvwBY4SkuUOwgb8gcqOT58odczxu0bjHtzv
	 AzG8ub90O7Y2VGf5Qw/wceaUOGs1Ivro/Meb2hKtlSWen56eWh1oPiKhK+z5olL888g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdaubSzL;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDDA606A6AA
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDDA606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdaubSzL
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9264e17585dso58649866d6.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575994; x=1799180794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=MdaubSzLNeBKbD2tOC2t4EfjvKacbXmCsnBpfIxOKAUg5k4uizJlii/WKi7KNwQN01
         Zq1FfqkLOc34LJ3/eYofDL4WRc0lxBqhi1PRMVYsm2UG0q3lTBHz2ECkWEfevpJ9Q9Jt
         Hvbw7Ckw2ysJT8qWd/UoOu4DUMb3rfUlFX6EeLJaelPeumFLnndRwOftNBV7wtIXs/OZ
         entCAmyrdaK3dPPsCnNYx8tmuxFMEXz5Xi2kAR+xT4vx/55337VnUbzH9Z8V5dlmOZCd
         JXc0S5xGecVGOiLM32t7cyirbh6sjX/2Dq+N+p1zgTBVuseU+5XyxStPWO3vftio2iwg
         NYuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575994; x=1799180794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9IesRydZmTXBUIn68Td8SxF44TTT+Ep7EF4Ftz8wCOk=;
        b=uLNe38OzYt0DSL2sZjGlRKsQHYDT5ZSqWjmBYFECQ7vmOHFaIorsuZu2n1IfD4kOcF
         gEoP3c0xfTxvptcKWBYxikmAWLihjOVb2fKoMiVK8bnbbajPFe/mE3BQnSDr3ppwPdEj
         GkPUD/O/z8xMsWvFx8MFfabm38QA2ogo/n0pHiEt1JJdQJprK3ZC5K0Kfx/xVw109zxi
         FW1kRk+QTLAl0JmcDCYGm6JG3ie21Eu7JDUV1jeVw+38TNLKcZlzUGnfSvkNZkChH0dB
         hB7WLHoc7jX+KhofCuAVE5ST1XS0A8wy8nPX31TL//D9/3Hkge1jmJhW7+Y1BcR5X+lU
         PvPA==
X-Forwarded-Encrypted: i=1; AL+hErHyTqWLAH0Cjq2n+hmVGyTGLKST7O7qMdhsXYyaqjTc5VtcQTSXvZCpENtyeoI0RSDl5AfC1dOfOR/dvFL0qDbqQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uESlm3J2ded0SUmr1OHAiTXDuekV5rt7fjEgVW+7XKZPIKKrTIb
	cCiNU+LYyiz5kJNpfh7dtBklihEJACKeRO0tUScfOY8Nenbwk2c9L7mC
X-Gm-Gg: AZFdTZdfoec/MsHoAAHLrPL5Jxt9S3VLQPXdYaTEt5+a6cStijsJCaBvBekEifmxJn0
	u3u6uPmhdEJG6h5j1UtTMaYWuS1V5wR9+5dKo9bYFQihmz58Bb01WEAxO12YXla9VnnCJEGwsgV
	isSTTBvDIePgyemWGTpJls4P9zyjgafB8mbcmzqfqcrOzttdP9vDk85trW6m3KXRLMLNKi63wc3
	b3kDBv1SRI1vdSmp5iu+RpNDKwukgmEXpUdi5Kn+k0VAjnOgWUKW3tT2CcZ7LW9IDHEqfLUqtlS
	A/P5wnBJkZ5B0iE5DvKT/F/fWZSFdtbo9bpYY9NRmFaAxAoASYoezXwd9BOCgur5kgqBJ65JOGa
	YYI0BEJ41SXaJEOCPp+yYcPVOYqVtBaOguOiCDQGpsabM6O0giQF91LYt2Rd6eYnYgYAbcYYrLJ
	I5MSryTVGhlHqpYcb5C1sePuqHVsDmpumaztA0DOvJjdY/rn2tCZphXfnG9vgySTlpJwc6zqprT
	PqofiXWRRTO3XqrqZ0vogmsJm8aCDFdJ8Y+1zVgD1lG5pW/scnqSvmCok5h7E1hXXURsSuA989D
	wQP7YpCfnnZ8Fro6skEVBfP4FhfxS99frS6tg9IRWMGICV8Lj9YIn6cbDugveoPy5/vvwaJcHk1
	yW1JCkE6AsdTSQZGeZO3yOVEHO8cEaKw5lk9LbGiTLdiv0tAkSaDwCWwizIQF
X-Received: by 2002:a05:6214:cc5:b0:926:9247:afc5 with SMTP id 6a1803df08f44-9269247cbf3mr54606706d6.47.1798575993729;
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:33 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
Date: Tue, 29 Dec 2026 15:26:23 -0500
Message-ID: <20261229202627.735341-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

Like on gs101, more than one pin controller of Google Tensor G3 (GS301) has
external wakeup interrupts. Unlike on gs101, only two of the wakeup mask
registers can be written, so add a dedicated compatible for it.

The wakeup interrupts of Google Tensor G4 (GS401) have the same numbers, so
add "google,gs401-wakeup-eint" with "google,gs301-wakeup-eint" as the
fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..9b2b52ac717d 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,gs301-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,gs401-wakeup-eint
+          - const: google,gs301-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0


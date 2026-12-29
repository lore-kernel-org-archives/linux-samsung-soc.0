Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575817;
	b=4KwbFu9EP1L3lYJGwI7EduG+c2jIyLrnkfTl41o8CILzR6qRWoMCT954L4YViGLEw7Yn
	 Bcyqot0DG6mF8Pl0u9MGFAcoXgA6OPkOubXzT3iZq3hcOwBi/XTbHZBqjOo92Q6ChQCY6
	 4fXJhGpbLinCNH+b6fOlGA2+XSReXPdYqNe52zLmjULg2hMk1uf0xkjDR0eqF1QDKMcUB
	 d8yiosqbC6VqNnIt4geOrHQclOcM7BQ8i03N34KHZSvnbn2g8PahEsiqFiePvALD/Ry4F
	 RMiRvFn9xqcKArkwisbJialuRUbPiJ2GEciGs3g5RcKHx9WJRoLe/9eqRoz1VosUfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
	b=3Ucr5Ay+SWjUYNwGALS2uYUZQZ8L+0isPbkIE/WGxFmfpMXu+NtLQht+XR/dtuOvCU6w
	 DZ7K203cugk20sQHAhZP8YkS0iLwFTrrl7uHGF/gIpuQLbAsTkzlUQ4F0y1o+3WvbHc5W
	 huq7TD5cXahKbOS35wmZAredqp8i4EFVHY+ox8FVL8Qy5HXO5gzDtwFjHWW3fJ6C8SgRG
	 V1JRNDQRNauCBAt8B6JzIshL9MPFr2fgHCwExMIn8+vov0OCzLSodcCfEqFM+d+kr0qwl
	 VN+niAQ7zsgvhr2RJekGQtXDLnfWONPBqUby/ouMy4THjVArB0cN1UueaLHMrwVwm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1585E606A6B0
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1585E606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56075a8ef5cso67332411cf.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575815; x=1799180615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=VFYIEiHqtQq53znwgU3hL3EzUV5D5u/RnOOI2p7KEEWFJ2fMzbVXjDuvQ3qweBSPdw
         8uUlUvvXWuJvTxag9AAWWAjBDQuf/EoRhMae0YxL6/fkRfzBZr0egLo1g8JCRW4w+RGk
         s3Uo/byJX10IWRC4s+1if8960Mo6PYKl3YZPeNKjmUZm3Gij20PPQ8Z0aZsTEU/Ui7j8
         uSGXaRwWzNRALMuULm55cX20gX6XZqTtpnKIE5/Pkd2XdyOJO/iBLW9/18P3rI7HdguD
         WAPQdFKRZ/5DON00vOZcOz9wED1QjZKthNlw5rqFKB1XjBcj5VAzElqhxFL+ITXXtYPk
         xPhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575815; x=1799180615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=BWCTdtZ4FQSWPiPWY6grYbowVtfCMSfQLMf7Auj7jEhKdqA7NQCNA6ejziQiGzHsFj
         B/UBnNJhbaQUDNjRaa2aSX9H0L4iOzZS4jjViOaFU3Hu/fbAfMbKwm1UmS+SLYTrtUAt
         dph9nBADufjZ7nEpuX3edWDMp+ZFWhj6+cPpr8xO81NOiHdWcbywCbFEL2xNuV1WVhed
         scMho7BE0uCuRr2+WOiJx7jS/rZ/+XJqBUnh9+UgcOU6mMj+o3IYvXdvTdOyxGXtu723
         oTvLSEYVFi4kN7PRFDrOrXlBeoE1mCFUVivBJUTfYpQ3VwZelcxGlSgFWp7t8f0viLNn
         JX2Q==
X-Forwarded-Encrypted: i=1; AL+hErFrYnrpshLyd+0A+qTr0Udjpzj3aCwmefCX8kNaTmjfZ4EYQseXUOnMqvJ0xSCWqD+c6WrVQuMODpxQ8PoeGEb7ug==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPaWZ+zRss7qggZNR+zKBkYNzAl0k6E6ppZ/3aIx9SyCkkwF4I
	JIn06Fumr0BiVCtxzxk5v6yInoBzkLDHT2N9PgytPet/9Qew1eh4K2/HjC0ZZmUmynw=
X-Gm-Gg: AZFdTZfEfPpG7BXc4NSOKDSUYk5GwtZnOsEGpmMCvJ+ggNmTs2d1HZUowaTDA+sB7Em
	P2hm/h/SoAdj5wpk7O1EgFGgp8uCiYV/cWtpOQCST7huKAQhQGcBmRajI741DunLJAAP4cSYvdM
	K9IvClpeZ1rAXCEhIZaLe70YtyI2bw9i8RVChyS3S5KIQ0+uwOTt/vCzyjarrcDPKZ8qIcUrHOo
	v4LSpaOafw6Dm+YlsV4d8O2Y86ynCkHsZVlFd5i9w8E8kb22YpBM1zIHuduTOZto+h02HJI3tUc
	bTQXVnuv/b9uIBLgJqtm/uKZQykLqPSOA49QkROAzoafX9gzpbyJbBkwYlzawxwEkXYSVqpUN0V
	MCV6BlxxxiWFuk4KyKJ4xccKumyyXFkwHsN/9zDF1AoWeGi47KrnP1wI++fa5HPkvE1YSm/Pecb
	nb5S3Wg3DGEgMPaiSQ1IcFk+pQz0TvjPL37nlTaBv4h58+0BUp9ALfQ899zANzBTbu915sdfYC4
	76lbaNVJLZbt8UXj6oj90XtvpLX6WS+rbRiFkpb2/L5JGgyuszztDpXpGahBks0IPgQytY+WA8L
	R5QXBe0A+CSTzgF+dEdHIuxFAJLxMsDBN+8Bznfjq4CE30iejKa0bDZFC1qypEQXlE0ITK2tWGE
	HXpRG/BcXyOaEfWvtc1ozQF+3DS8jo/Swyt1JIjyUB25CM8M2w9C9d4H6xz82
X-Received: by 2002:a05:622b:289:10b0:560:7575:5385 with SMTP id d75a77b69052e-5608f504ae2mr321551941cf.71.1798575815120;
        Tue, 29 Dec 2026 12:23:35 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:34 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/12] dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:46 -0500
Message-ID: <20261229201955.731569-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Document the system registers of the APM and MISC blocks of Google Tensor
G3 (GS301) and Google Tensor G4 (GS401). MISC needs a bus clock.

The registers of these two blocks are the same on both SoCs, so gs401 uses
gs301 as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/soc/samsung/samsung,exynos-sysreg.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
index 845e0caba15a..deddc38e719a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
@@ -21,6 +21,8 @@ properties:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-apm-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos2200-cmgp-sysreg
               - samsung,exynos2200-peric0-sysreg
               - samsung,exynos2200-peric1-sysreg
@@ -50,6 +52,14 @@ properties:
               - tesla,fsd-fsys1-sysreg
               - tesla,fsd-peric-sysreg
           - const: syscon
+      - items:
+          - const: google,gs401-apm-sysreg
+          - const: google,gs301-apm-sysreg
+          - const: syscon
+      - items:
+          - const: google,gs401-misc-sysreg
+          - const: google,gs301-misc-sysreg
+          - const: syscon
       - items:
           - enum:
               - samsung,exynos5433-cam0-sysreg
@@ -104,6 +114,7 @@ allOf:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos850-cmgp-sysreg
               - samsung,exynos850-peri-sysreg
               - samsung,exynos850-sysreg
-- 
2.98.0


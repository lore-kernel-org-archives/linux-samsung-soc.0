Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575818;
	b=HMeLWpzc2RxzFwLu4lN4XB7C1hSHBbvWxl6YnM8f/kt07GwOEokGHCMRIQjCtpFFj7hD
	 xi7/7ttLCJIPZrj81fLzLSB4gkzVqzs7ocblla/JqwxSeIF4xIwjUkFLx3Jf3S0CCYQ5K
	 mxZfmDAsZYjgnNLFN0b9HapN+ady8jM8O3kvNgtbZ5Ay32gZK/9MBU5xBbbIAe43jm0rI
	 bnwD1n+3Qp3NpA1Maojz31eCxL60c+g3fJeStvHNoq57K616gzyes3ftKicI/WO4xvA8j
	 eD2NWESe3e+i7c8sbUurGu1E/uZhKgNaRhZXuBxk2MzLaZ13GodOFDMugCJB957gVpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
	b=FdYzw0E5TBKXSlJf1BfE4m/P7QhQZFuDd5GJx+GHWHrwWoh36nYxkOrQV+tkJzZ2ttlJ
	 BMwJO2qUnR4pCx48e1E9k4fXzhLzcE2RU+bEIwMBgu0GNQFKFEYR5DlzJpzxx4ta8217z
	 QeeNappQLnySly4XJR5hsD5V2B0RqoDnLa78Uf7twBqWS2cgrSVrwf6hn4sIZ5rYKZTCi
	 JrBR7dopKglNRKcSIA/PiU50ebhQ4pnuZKPc2WAG1UsFPODmDYYk6plTJSY8MJGJyZGTV
	 S106yFjACecr6h9gB7OcQ0lont738JTH5XRLzV5WTjKO6LHjvk29vDHf744CK3OuJcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E88606A6BF
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 20:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E88606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56074c14164so77659541cf.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575817; x=1799180617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=tYFIYQJlGRsAmhFaTBUzeX00FbrDdmtbvMXqVeVi1psj9dm0GUplHNSp03+o6N2qAH
         fbOWhHQ1TJ18+S2F00Y7Juau7w7PHxrnjFot8yTjdvvs00/VVcLcCWnboN1AwEgv6AnH
         2jXuLKVK6tuhIxpdKd5masfn4zyidCH9ajm1M5rOK55fUUiXAb02rKSAXFhp5ACclYv9
         eemKtUKSfx8eDN8XHGe0fvIkPS56888FWHtBEdDuyluLXleg9OcK6mc4o2VfydBuXkdZ
         lAYCB4u5KmNGL6zISXPfbX3x7OjjWCat3xe/nVq6KAK8eiciNhqz399W8KhgGuQuAuik
         t/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575817; x=1799180617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=yqzZ56jqRWFRTCzA2sx+WEYhFI7B9TtFyNJ+Ickq/QfkcrMMVVBzF3K2RHlZnsQbBE
         gclWahYH941CZ1HsndIPMGYUwvFKp5N+p8hhSbsgGaa7VOsEC07dIeRJEJEu8puaDcPu
         pE3BR/EZ8vzcSZjZJ4stifpW4K4IlpWqHqqNAixszBSC5YNpHpReZTxwdvpMpxEsb4vK
         hhj4fFak2W39vc1p9/s96wAn+zbjHTDamN0B/2t992XiUVwDhbTmP+yJcrWA9u3BcOzo
         6O+DWctIcw5FgSDJcZawX5M25BGR3S94a5cQOIpN3lfrJjoVqlulqu9E8zRrtzFzwlzA
         wM9g==
X-Forwarded-Encrypted: i=1; AL+hErG6EQc3bv4NV37OSbfViVgpedq1Vp1XSNaKqbgfyNjuVrhc5zNHgHKff+a6KYKZ955BCzWjE+R/aADQ2hZ3NuP4kA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0MA0r3/Sy91N15KsVLPgx+KDoJW5/774yuK1a0IaZaUECPwsm
	krl1AKmcI6CvdIDvw0Q8rpjoZ79teUKsnUUY3fTqI772OOIqS1nAYByZ
X-Gm-Gg: AZFdTZdkIknEFsuH3GI36H7bEWh+L6Sv3gXJWA67kYWJxK1foBef9CPCAi/TfIWnR/V
	wO3BzcR3BrEaptbZ2L4Zwwhks26B+WTBoxfxdkIy+0U+HnbDzpKEcVGG/5E78NAKADWFIaGTPnM
	E590HAj5CgmeRgGidpuXrqSV0yMwJmz9HxFUBQcrrj5Zjq5DaLE1y5D7j2fBflnPH5A/6PmKJ/j
	w/C+BX8FiyzMivwOdDBWjbciXCFzZucNIp7F3jzEuzpi0HpGNsmD+agsElj5Jfyla8LUPXi/uIJ
	ovpESeqIrkx2G4mRIzE7IrH+d5a5jI7n2T4fY9R3xhxT/DHUlX1CadkiDdQxT0vP2f4o1u7C8yw
	lLBgMGIuYnePCt3mGYy1C4SRU2Q0lJHNp+mNrVW3f+72/lmAW8dRZqXjRoaMup+CqiOLFdkp8nx
	90iKupuYHJRhMaA3zvmHjhbLi3OFzx1Onza/5uSrm/5zRGvRIJWVJ9fIfjvKJLGrj4PbOiSRVfa
	2GoUQ8DNGG0BUq5/Im5wTz0FK/GR6DOkoW8TpoeWDYVVNNtmAHBJtG122SfG3JgA+j85rLWrL98
	i7dZAZmgTasHHo7V2bZ8pDEyDcDuwX3l3a7YZU70jJrM4WDOwBZQUAortCLPVd7U5ZFMTBWfhLI
	vj130SiAXjYEYownKe5k+F0TBnqzWBpkpNkC6Vra/QH7+WNXTLSTBLNlMag5WZQ+gZeSXzv60YH
	wll4LRDw==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr402401551cf.71.1798575817494;
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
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
Subject: [PATCH 04/12] dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:47 -0500
Message-ID: <20261229201955.731569-5-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) have two watchdogs,
with the indices 0 and 1, and the same PMU register layout. Unlike on
gs101, CLUSTER1_NONCPU_OUT is at 0x1520 and CLUSTER1_NONCPU_INT_EN is at
0x1544, and bit 4 of the OUT register of each cluster enables the counter.

Describe what the cluster index and the PMU phandle are for, instead of
listing the SoCs that use them.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/watchdog/samsung-wdt.yaml    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index a32c47831577..cb37d489e72a 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - google,gs101-wdt                      # for Google gs101
+          - google,gs301-wdt
           - samsung,s3c6410-wdt                   # for S3C6410, S5PV210 and Exynos4
           - samsung,exynos5250-wdt                # for Exynos5250
           - samsung,exynos5420-wdt                # for Exynos5420
@@ -28,6 +29,9 @@ properties:
           - samsung,exynos990-wdt                 # for Exynos990
           - samsung,exynosautov9-wdt              # for Exynosautov9
           - samsung,exynosautov920-wdt            # for Exynosautov920
+      - items:
+          - const: google,gs401-wdt
+          - const: google,gs301-wdt
       - items:
           - enum:
               - tesla,fsd-wdt
@@ -51,14 +55,13 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [0, 1, 2]
     description:
-      Index of CPU cluster on which watchdog is running (in case of Exynos850,
-      Exynos990 or Google gs101).
+      Index of the watchdog, which selects its registers in the PMU.
 
   samsung,syscon-phandle:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-      Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos990 and gs101).
+      Phandle to the PMU system controller node, which controls the reset of
+      the watchdog and, on some SoCs, its counter.
 
 required:
   - compatible
@@ -75,6 +78,7 @@ allOf:
           contains:
             enum:
               - google,gs101-wdt
+              - google,gs301-wdt
               - samsung,exynos850-wdt
               - samsung,exynosautov9-wdt
               - samsung,exynosautov920-wdt
-- 
2.98.0


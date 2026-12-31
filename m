Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683359;
	b=yoDYBrVBhmtGkJh5Z7rKKlA7ftzi+1keSvjvB6a5F+HkYlEQfhFG4i2yreBgbkxOtBe8
	 woNMajPIVKTxDgoPGQEUfkwj7leRDebwlU0gDDDKOdOYrXz5VN92YtxR19nINJZH0XB90
	 G0UEs3xovyiR3e13B/zDfdjJZLZ5DOKaWthXOTSRU5G/BLlwV0t6YWOFgBbflx6veyDlg
	 iRV5yv5EyCyGPYrcWMOjdN965GZ8cgK/dMMSRtXgcBvsYmKilZJZFfTMG+zzaKoUHXpMq
	 p3AvAvsnl2iY04Pb7Y3TWrcCV/GIGHnAW5EUjrdrfL8IfcYlPEs4aYdxDBrrob/2dVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
	b=FUTg8KxfPjhmId5GjuSlRDoXOg1b4kOZ328LbaxZhbraK98DTlyiBU0XWX9CG/GxV1PQ
	 C1EJ/VnN4p4bn5K1CDoYcQT4HCTRtMI9KzI9KaeqwFwMZZhNEOc8qXFIAlBwPb12OCpfS
	 RxRfHnrOGfozP8XTqlymfvlbNblP8X23NNF0wpPkrFsx/6+ltmVDFw8gWUymO2iQvtNH5
	 N1vwo5vD0jvHZkxEqB9Hm+Uz465rJP8SIw2wM0Y7b+vZejLCe43X/NTbVzwcntoU7cKp4
	 r74WXoRezeR3dlAyeHBxSQzmK8EGfPUMbRaAx5h7B5ZIDzie9l3zgfpzKu5tFvgdDWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SOXsOI/L";
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45993606A68E
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 02:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45993606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOXsOI/L
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5608ce4f308so81112161cf.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 18:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683358; x=1799288158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=SOXsOI/Ly4TODDQ4YZRaBaAWd3qi7uYFn3uNimGtU0ZE8cfW/Hm9Lsty2tgsoX/7WR
         azKsUpqs2sRsNmCrjteaV8i601ccfKXrrXyxfJF8+sm7TtAZ8qn14Hc1wAIFsr7uVIg3
         RMZPgOCj9V8WtnYo/PRdvaKWb8ayUOPc2+5qvgnOsZGW5hDo3cCGggGbzzmFNxCPIpYJ
         Rc+iosxKqm4uLEIz/BIz/MlZq+eD3kuCMlgKJe6Q+jADaJjq/MaHrs97N8qDneV/KkYY
         Ja8wdHV5lz+0Se28pdPuczzojVZ99pPjEbgCXbvYndLzaUQgjaUlzZ9t3ceqKpgmbtkZ
         RNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683358; x=1799288158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=EaMG7KL2aqhfEqFQ5IMB+xwgY5wW+6xpXq1KV8KyjqjAf9CIPQhjVHTgAXGef31otS
         Vwe8OduS8QZWhFK0H4CWJ68wxKOwteedPR2hsupnyAa3BXHN0ZMCqgCcYxXMWiswmtSe
         A6iL3uI4oqINiKLVSkq0ZTIsY8fYpZZs7i+fgfmuq2pvQWvH4oT0FctVk0/jvgyM1Qhh
         Ao6oMoEZPcM5GowlCkj/tSkUxNC2h9F8EZ0y0rcKxTOQPCo7tfnJozXy/Kc+jANzdZFT
         Dlqq4DuNQFqGBr7CxmdJRtFgQl74u4+I4xs6qyS5Z/Yh6NIEezCmXiVjOw8Zq5B/YqdZ
         bqmw==
X-Forwarded-Encrypted: i=1; AL+hErGqob1KZOBp7HVCkP7oPXuqHz3gBEZN7uDAtOcTgzOi/MrgjTrWIPryzfa7+1/47DAW90hsFudB0rvCVjRJAHaI7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMkM4AbK0GamPPB9XP1ZAsJyjR1eiF9J+COnGBFFKgWxWHmyM8
	n5csUViw8jBDNfgs/7QJge4iSMeXgb4613P4pDHkfazYndF4Dc8s/TNq
X-Gm-Gg: AZFdTZeBW/1AwO+NrfF1FK84ETPKSuNEvv6tdkpnql1y2YTgZ+nB2XbRnr3MoxRZIB6
	sY3QcrwPOW+SzstJh3xBXC6yWYoLaPaQ+w/ZezRDQ/oRDI2EpnGEkLnGz0ouMahXGgjzNuk7VZy
	COWsC9A0U/Xy0/iMV1a+Oww4odGoQuj38J8McxMvLGMOg+oM7JulSZ2RCmN8VBKoNsDh3PDkvTd
	i3lat7CanLARgwgtGbMCanRQI/xrEMxSlI1YQ6W3G/1AkCR+X3L8CiiIZdxoXWRSkT39OHibtZr
	nKTm+zlR8r7zA9Eax4o8KuIfch6AYq8ZzzVVzb/fXn1RsQwRTL/NWb0/LsYmvG+CrWh/B+9Npod
	4wliSMwKmTFLT5Qol3mmnX6dD3w7zjqzBbGXsHWLsh7uyLtLn/N1RLo/J5UqMMG8YGmHRZaO2dJ
	ivtiGdTcdOaOf/vEILOONqp3IVdvhO8WXoZr1tRDT95quRkMuwp35WBaorYvRxRdywKyYBpEyF+
	1dVYMfvwL1pxV6S5bPJuE04Il9G9PzTCW+4x4zPv1mJzXrBySjm8svVJDiUx/3WObMhy6xxc0QQ
	REWTx6VwNGEgdIAjl5pHmSMQR2KCxTTWSgaqm9bcax0wkikLNXYXZSj7XXmATT7jp1PWzz5c7HV
	0qt0jWBGr/22pruYLyl7BKt7A5fipN4ZRSLwEEu1waeHXQsbNKcfPo8rA2NGR
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr508545851cf.4.1798683358191;
        Wed, 30 Dec 2026 18:15:58 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:57 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: clock: Describe the Samsung S5910 clock buffer
Date: Wed, 30 Dec 2026 21:15:47 -0500
Message-ID: <20261231021553.365721-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

The S5910 buffers the reference clock of the Exynos modem, and draws
power from the battery even when the modem is off. Describe it, so that
the host can put it into low power mode at shutdown and take it out of
this mode before the modem starts.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/clock/samsung,s5910.yaml         | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml

diff --git a/Documentation/devicetree/bindings/clock/samsung,s5910.yaml b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
new file mode 100644
index 000000000000..48ecea5c54eb
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
@@ -0,0 +1,45 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/samsung,s5910.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S5910 clock buffer
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  The S5910 is an SPMI device that buffers the reference clock of a Samsung
+  Exynos modem. The host configures the buffer while the modem is in reset. It
+  puts the buffer of a modem 5300 or 5400 into a low power mode at shutdown, and
+  that of a modem 5400 has to leave this mode before the resets of the modem
+  are released.
+
+properties:
+  compatible:
+    const: samsung,s5910
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi {
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        clock-buffer@5 {
+            compatible = "samsung,s5910";
+            reg = <5 SPMI_USID>;
+        };
+    };
-- 
2.98.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794175;
	b=wPes0R5ECkdGZwyrgde5oK96yY+S6BEkjWp/zAkelYQmmPvD6K6V51Alm+cCnOqg6hz/
	 DLXoOIFfQFcf3Jnq5bl2tL7V50ZWa0uoHT6HXuYWDPpvxEn5mXSzh9/+EHKqWOmdxDqje
	 4C0qK4dFYjUUQw4FALRZS1v38J1CzKnupTUPUJgzbJgA48U92FI+3HMTBRkSdqEMMFLsC
	 W5pw/lQ7ICd++H6G4ccFbo/fHtlujRG6JcQK94jTocDHSRXMNxHUDqZSxE71vAoGvLbEv
	 ldLLjsVzcAQntVHVwKrlBnXhjYLXffn67WhckNnPFJQTTfpkulH9lSItntwIY0aEe1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MH8euOky92ddq5m4nvOzXDdzvfXXzzrHRcwNA9DkipA=;
	b=OYq3gv+bJkzSwNAeyZOLuXgEZ7IV1daiSs4GFoL0b5cWbPUEBCbmTFnSK2aLFtR6E9OR
	 Gnb1u8gal1tBHBuPAKaXWKQnSzpZ2G+vvPO+Lei/OtQc+A1BNp4XnNeOtB1bH2eY/Yvs8
	 uX84MRXch5F5w/KwodrxQhG7eYlbaBmeSIcz90wDoAQxS4k3DJi7YzEtK/s8GwM9CAHtH
	 Ftj56wn8zpFxHicY/CmrS9PXQAhyZGfKnE6nR2zPLyZdqFmuE8nvs6hbfgUi9hilIvnmZ
	 S+81XTBCm3f3QP4GOVi8PGVg4vn0EGxT6JMB8fyZbpdJf8R6xTIdFW+75ngwYF+7ehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0USLeuUV;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7CB606A330
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 05:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7CB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0USLeuUV
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71aea92f666so311796eaf.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 21:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794173; x=1797398973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MH8euOky92ddq5m4nvOzXDdzvfXXzzrHRcwNA9DkipA=;
        b=0USLeuUV8WTdfOWR1LSfAfDNxQS/tIV/BAsU3UBTs6d+a9D0wtUwRId2rLd5qrMPiF
         0TKVUo8MytmnT/QJX7Tf10ilWBFEyasU0O44OVGJGlHrOWTC3Xwwkg9U6GVTuL+MV90w
         9qFBDDsqGc2KFlE9tt1snvTrG07kIJNOHSZvH4lec7tYt5neA5/NtMY3Yl/u0fAib6f1
         2qGeVGXzbs1RBl/YfoIbZ+PzChjheUFKkmCKwu+4Kvr9yLu02dTDZU4xgC9ClU0ek+8M
         ulyarO22cXUXtuRaXAvlzyYn0OWOiDrHfBpAfQCSOOF7x9Mova7tPwi8XKlvMhauaxl1
         hl6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794173; x=1797398973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MH8euOky92ddq5m4nvOzXDdzvfXXzzrHRcwNA9DkipA=;
        b=Gr+MSSkOKVEcoCtIUw2zlWiBNT9pQIF1C8eY3i2gotQTRP1ojdrt5ShTU0y2EQTcyA
         j+OncOBa6RwUsnFnsQn7IMrLEzQRUk1WTAhxruZN+Atb/J5tZ+Kn9S16svmupqo6CKH/
         pSLqfpT2jjgCHpV08FMXyjXkabOlCqSHXMar7J3FagG+FVAL8qH8ONCUpXHa+Rj1QSvd
         tZ5RRyzRtI4KXsIBjW667rSxv4IXgRSbI5SOQx7p2+NSbx2LlPcZYfzcDSDDwK4tnxHY
         RE04k/s27W6z5E5Nsr58Dom0vk3solp3zYXmcpZXulzF9TnxE0QidZWAJjytrnhUTI/+
         jO5g==
X-Forwarded-Encrypted: i=1; AL+hErEC2A2gdybXTQ0qToqSeAxdFqX53zgRp9I3JP8FzoK5XvUrHfyJopETQnqT0uRrRvjwcN2NcmnJpXLO1FQjjQF5Bw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9hP32oS5IDd40R2bI5CmGplxLvvkcFw0/0tvsVAGlFyeqAwWnp
	2R/SdQuwfse+ZxaXphXvsLAghzvvc6YPtbLU26jEhrbBtrhJbgdZCfsx
X-Gm-Gg: AZFdTZf21tQcvTBA0z2QSQJiq/qM0CZZrsFFqyke2Dw7YPvEOgXg6RAXsgEYGWd6WWy
	AOylRBSDbBiwATfwXNltNpzTotXJIczJxOhJUxlVqw+ECrIN8VmcXeyNe//xleoKBfJ8BBS9rWp
	Cdol0Tpqi+uA2XF6BqKF0ZLBSeS02YctxUOT0y7VO+QdAeHcYfyAsbl0mO4R3K/frfHcTxuB/1l
	JVx1FayLiSIK6jdCaMnsV5RG40MKrHIoZkSTROKLhhXyFKC0BRwJcS1/QGwfQubu3TxKVrExmdO
	eF2Fx73JPn5GHnSle4tu+z6ABVko6Ja29Ovzh2FAd8KDy1fQPQWaFQCfttj7CB2mxM75aQkIhlx
	UbxLnSMn1Gt5mjBZIucgItaapA8EU57zpEZm4H2EzvKmWYO6/NwazcZSOERSMKXF5FYyQzp9kjR
	wSnovW6IOGAb8xw8tsseA1AjxZbJFRg7X27cAkCpVfttfAPhZ5Hdr7BEdddVG/Tkzivx0h4a0NY
	QlJVGFmRsp9mSOvPSZXSrKz4ONa1DLAbuOW5SkOrbZL2x51imFvqe/JO+uDDNbSUdC8LytxgcmK
	nA+l/6/Z3GEFv6YwDS5uNJ3L/pCY0garuNXZ7Ng/hLJp8IpxzhRb2lqUcvFJTE7BVeAgT3pI+PW
	QLQSPYe9a3Wfkc1+dbFxnvRU0XbFPew==
X-Received: by 2002:a05:6820:8595:20b0:71a:fb0f:810b with SMTP id 006d021491bc7-71c29b897f4mr831711eaf.29.1796794172962;
        Tue, 08 Dec 2026 21:29:32 -0800 (PST)
Received: from localhost ([2605:a601:aadf:5700:264b:feff:fe59:d7f7])
        by smtp.gmail.com with UTF8SMTPSA id 006d021491bc7-71c2ac90275sm1400321eaf.8.2026.12.08.21.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:29:32 -0800 (PST)
From: Sam Protsenko <joe.skb7@gmail.com>
X-Google-Original-From: Sam Protsenko <semen.protsenko@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Alexey Klimov <alexey.klimov@linaro.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Thomas Turner <tturner@lineageos.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jakub Kicinski <kuba@kernel.org>,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS, mailmap: Update Sam Protsenko's email
Date: Tue,  8 Dec 2026 23:28:58 -0600
Message-ID: <20261209052858.5976-1-semen.protsenko@linaro.org>
X-Mailer: git-send-email 2.47.3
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

From: Sam Protsenko <joe.skb7@gmail.com>

Change my email in MAINTAINERS and update it correspondingly in mailmap
to stay reachable.

Signed-off-by: Sam Protsenko <joe.skb7@gmail.com>
---
 .mailmap    | 4 ++--
 MAINTAINERS | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/.mailmap b/.mailmap
index eea09e36f852..f1bbf2e7734d 100644
--- a/.mailmap
+++ b/.mailmap
@@ -856,8 +856,8 @@ Sachin P Sant <ssant@in.ibm.com>
 Sai Prakash Ranjan <quic_saipraka@quicinc.com> <saiprakash.ranjan@codeaurora.org>
 Sai Teja Aluvala <aluvala.sai.teja@intel.com> <quic_saluvala@quicinc.com>
 Sakari Ailus <sakari.ailus@linux.intel.com> <sakari.ailus@iki.fi>
-Sam Protsenko <semen.protsenko@linaro.org>
-Sam Protsenko <semen.protsenko@linaro.org> <semen.protsenko@globallogic.com>
+Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@linaro.org>
+Sam Protsenko <joe.skb7@gmail.com> <semen.protsenko@globallogic.com>
 Sam Ravnborg <sam@mars.ravnborg.org>
 Samuel Kayode <samkay014@gmail.com> <samuel.kayode@savoirfairelinux.com>
 Sankeerth Billakanti <quic_sbillaka@quicinc.com> <sbillaka@codeaurora.org>
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..2ad43a441fa8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24951,7 +24951,7 @@ F:	drivers/clk/samsung/clk-exynos2200.c
 F:	include/dt-bindings/clock/samsung,exynos2200-cmu.h
 
 SAMSUNG EXYNOS850 SoC SUPPORT
-M:	Sam Protsenko <semen.protsenko@linaro.org>
+M:	Sam Protsenko <joe.skb7@gmail.com>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.47.3


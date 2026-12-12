Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047638;
	b=gHNBd3x+SxW7MMkSbxuztPrKYR1KAaFLKrwuFFM2eWE4sEQQowpOexcDyGr8Jg7nLXOR
	 PgBoQnPas3YEPfbmgGYRfInKLKuSglQrfaos9sFt3y5pUoo2FbeOy+D2VeV+G4qthcINz
	 uhb0/CMiiE5itBUXoWa5HdbPep+cCWkOEiV5222m4K+E12JzjlAHUy+HG4Va2+86YwMOB
	 cnac0W60LiLNBq0+aQmDFjPybNxowLpVsU9hUjNSYG4ljkFQxZEuLihdhpGxrtE1hMa+o
	 kojXvIP+f1R/ubhxXtS5Dd4Jq0Da0IrQOE+macephsyJcTZXKy0x4hnd1soIC+zoXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
	b=et0jy9fHXb53Qyr79YvQPU1A8pKYqho0Xwds7OwkU4/08vtX44p2VAchuf0AxNWf1n5K
	 ac/OaYENXDQeOjH0J610FoZ5UjhHrbNUw60pTeJn94xaDCIbx5DvqgeyZFnhGtK1Aoui0
	 CaHmR6HF5cQk9jjacll9hVkc+TbSgnXG4sktGf6aLFujz8ggjsp8vDW3xaCzcdliElRAE
	 Bluc8XalcR00NmAp8kAwY0S0z3GZwng2sFYVOh3qrmWijvuMzuwYcsF6BmJSadZLn10PK
	 o3nUFPyZUndv8nTqeSjFZ+DqKT9RzWM3KsHPbOgFjV4gKXZMLQT+xx24s2n140bx9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoSr51Ja;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E332D606A32C
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E332D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoSr51Ja
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03f3631b2so8333045ad.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047637; x=1797652437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
        b=BoSr51JaSFA+3zq3e3AcEnxRe5xS1UUIduO0+YAoOHW46/m9zBHmvCEQUT7sOEMHK0
         qn8tw65N603TUJ/5E5puSr7LCjQZuHiFUsKYG6V1vS3JpvjbUYIEPEoNClIZxHWMcB1q
         FonZVlPXxMMbt7TeQBnJKM3jm+MzGSTnwAfC9G+yYflWeWdukc7m5avCf2NSK/Ut2sD+
         amd9gw3Hrfq/YvCv7d68lRGrGR8Uo4qXyRJxv1uXuUslDBNcm5OGNa9XR45uQhnjSImX
         BFaMcm5GoU3hhdl0yrTJ+Z/kG5QVxCi4jGwE/XaFmxEixcJkCLA4niGbON+kG5trtz4L
         +Nzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047637; x=1797652437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
        b=AtzUQ2kZQU/on6sWIVQMU3GxmZA+FYC0Ga5M1Q+ryz4czx4ilAQTGT7XzAOAPCkL+k
         aiejmD8B3gAwgjSf7m29S1m4RqLj2rMdC9MsAQ8wUGkwsYwEbiL42c9sFddBvpNNVDU9
         i4MpDKYT+pfJjEedbzaVT3D9qLAgqOPjbuLvLQHgKckkf564Vhjw/8aqruE5OjsEeZtD
         0Yy2H2PK/F4wbRR2hGj/+UlYW0YkAVDgc/trILYRxWCXR5A4C5/PHjki/6F0/rFKE9gW
         STcm7N0KLqFctNUNBJNJHnuATrPQaxx67p/W23UHSV9aeIXWvbJ/JcK6WhpldNH71Ma/
         dfAA==
X-Forwarded-Encrypted: i=1; AL+hErGU48wNAc2ksCnRKNIgu04FPJG/u3B9gTeroxJLlK1MzlWxRdDZ5iTSRiZUKBwF/57HWYZVuGLZEjY5N66P2bGK6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGm3kpe1CqoftepilYUIeuP7IrU00r/UctKLret+pb82e/d9okP
	/bnqwlTqX4DjwuuwJQA1vQO7sa5dWdPGqdzWpGzIBnxz2bF0WViWWdz9
X-Gm-Gg: AZFdTZeb5l8vl9Of/Q+Klrp4wKMQJDWEApcz1hP8XGOlQub7XrTAsdArt8z5aEoTdFH
	gy/AukSwPw7dNjXFO0cLQM4F8NVIPb0xAsNvJeYC6SV3u4I7D0i/o/XrfSr6Glu0y88t8GUqETo
	zNL+zzIEOMJEQJXi9E11dWeC4KkFsS4VmcG3uTn/jiADLzmJK7cHwuxQmwzo/WCeeNvnpuOmk3Q
	C3dM4n/3oE/B1UtX1ponvkxRF3HGra2ULkD+ARRxoyYsZyE16wCM/nrVbjak2aYnrW4zrCBF/Md
	Sg1K2o9IUeZIwIVTiJ2+V0ryKz9gJXg16meaCd67jrhVq2XA03+aj2oV6id2mZfVWbhWlx8rVrl
	H3ou4FuUlqsjSpfqXXmqUBSbrZLiyqdPjFVaExlUsI8r68o5Ny76f/gJLdTh62iXyp4vU1/v3to
	d66MXR91NVrKRDK51ZUrn9ixDSXzfLeqa9sFvgXU9p4p0EWB2Nj81dncl0C2Mzj6205jbFymV4a
	RtOOfNdQweHUZpuyY/vaUr7c+T1bPV7N9kFSf7v5+SIzxXEXwJj3sNDvKHVUNb4UyWNMgLFGhcG
	w/HY4K012pWH+fWbbJmIoyepzGMOTmwdKcU86fK72Gs=
X-Received: by 2002:a17:902:f609:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f49f38930fmr5100895ad.2.1797047637139;
        Fri, 11 Dec 2026 19:53:57 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:56 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] media: exynos-gsc: reject the read-only selection targets
Date: Sat, 12 Dec 2026 12:53:22 +0900
Message-ID: <20261212035339.4046385-4-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

gsc_m2m_s_selection() accepts the CROP_DEFAULT, CROP_BOUNDS,
COMPOSE_DEFAULT and COMPOSE_BOUNDS targets and stores the rectangle in
the frame crop like CROP and COMPOSE. These targets are read-only, and
with G_SELECTION working, v4l2-compliance reports it in testBasicCrop()
and testBasicCompose().

Accept only V4L2_SEL_TGT_CROP and V4L2_SEL_TGT_COMPOSE.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index d873ea53baf5..9ee5500c7f58 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -499,13 +499,10 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 
 	s->r = sel.r;
 
+	/* the DEFAULT and BOUNDS targets are read-only */
 	switch (s->target) {
-	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
-	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
 	case V4L2_SEL_TGT_COMPOSE:
-	case V4L2_SEL_TGT_CROP_BOUNDS:
 	case V4L2_SEL_TGT_CROP:
-	case V4L2_SEL_TGT_CROP_DEFAULT:
 		break;
 
 	default:
-- 
2.47.3


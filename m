Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047630;
	b=jHBoO1eIs521sO2tXFbO6W1dPJiEZJ6XInvthLS6bt5hmN5A57tDw2rAjn2KpA8zqXrv
	 Pb5HeBnf9BG80CyvxehnHqYhc6ZyCqemmulE8cJJhBGend3nI9HkhyJaZfFT7LyrS9EWc
	 NFpE8Jf/fwFismHdJisSmdoe4karbodPwoje8LGxBUUEWINRlFbr7TLalRKOHeIkhFHv2
	 RjNcu6qksQv9+ADX6Y1uRgyc0ke0g2knVRM30xgAKfkKeeZJoZhCUeXIRLbUY6J58AQxq
	 efeZqTmo+mA4G4kPCLbQv3hOMO1Waz/C4yozT4VfVdhc085j6pBMzLA+zLgx1xwYMBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
	b=FCqhbTNnv2AmfdLaIbA1wgIUu++mj/BnwYAK9Gq6lGgEPHgfy4f7qhu5Tc0ySgqoVo4m
	 1aohAon67oJkgTt7KQZ3EkrUZUwzeu6eFaCEQ4u6gvCpk4geCxA2zNBk/UENFrD/Cr/aL
	 RrHEvzshPfAYgGRaJSJjnACbDoe5Mdl0My/YzesDc7w8fjQqP9Zz8I9C1RAoEkB0yabc7
	 dI2M+Fw/9L+0WWtxRSCkdoXsbXLu9G1MxATp4+Kli7KwJF+ynbTliz3/5TejhOB5dsqtE
	 9i3EmbK1VH9QjyzVFYYEMlREs/+G+ppPGS4rfS4uUntvQRrz66FGZ+kq+xuBi7887Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q68Qyvj6;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858E8606A325
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858E8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q68Qyvj6
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0213202fdso9629885ad.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047629; x=1797652429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
        b=Q68Qyvj6V1AIiGrPjeX26qK3drV/1Q997Z02a4fYmMmQfr4Gw6n+wI5D9CFkt2MkKM
         yXPpRGoDAIOM/ZP2GdnGXNb0p5i15HU/aJd4maiIaVVDaO9ml5JwPFczq3ATSqDwmE8o
         umZKlkQgV6V+iDpaziJAe+P4QUtNcmT4d6p2uStkGGs1Z7UwQe2tY8Q3aDrccJz+xWlf
         mjR+y1mb1VTiZAB2Rkq6PuzLxLj4U4aD01z2Z1Hb7zYVTvZTH6+tstRtiu9mgriKKQoP
         Id9rVNhkN+ov5jYTg9NWQITVjlowJmaspHNw7e9AFAzhsIHW7F1OLbkVZBoPS6hWH0wM
         RO3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047629; x=1797652429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
        b=gbFX5LtNESu1xR0GiMPjTo1fbdx9mu5FUqBuhO2ZPFHdP8FLZQbv9wnVR9+CklhWqM
         6eXSBS5RkcAYglELCHoxX7AAi6Q/4j6pukBwM58rWJdwbN6gG+EZMygvCBoAYuF3bf7z
         yF1uzfsPH9SigU6NHx2K6WEG1rzxhHt1usfo/uu7yRessR1jLa4pW6X8KNQ/mRFKVfr8
         RQLAVzw9NwMdNklDLt3YhevQg1HA4rs4/wMOq1lPKFjli4+7SHKbyMACVyscUh1iPuBG
         MlwH5B/EuZJ5p87J5+DZdL+1/a6RMQIcS1WlfBPt5vKs3/yXSeU2IczCWIOD6U9JL8Gm
         OtDw==
X-Forwarded-Encrypted: i=1; AL+hErHRUQoh1+t9rXNmBYDRW/6pY/VMLvJsvYt3zmat8chsEz4EvQEhPdS7UVwn3qQ0xRex00INZpNcZgIwTPv3d1MP6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGHmMLnisUO0Z0OF7we42q7lYQWmOvQZ2kAua6jglQyrRbUfj7L
	dCUSSgFaS54SS9lIndVCvxu1NHMEx7qf3VlB0ZaK+2ugCdlBI7nQQQXt
X-Gm-Gg: AZFdTZcsX27+Oub+inx4tPjBCli/FjLHjnfeEth47zRz7vNrwowZ0jWwMgtcD9yy7x0
	2Qt/JWm2BF8BQnHrNN/UaZojD1BU20SBZvR7Oh06vcpkGvCORT0/SUktSd1kH1zNUa8niGgj50X
	cO8rK4zFoWg+ca7/g3MOT8tqoqJzzTUOLiSVOM4HftDjdKINkII/fUWQQNM4zWtnT5c4TfB6qWD
	icVZdHW8lfLiPfPwzj4tL5JxZ2dg7R8DFgsXBGFU4N81aKjbZBLcarwvSD++3/ugfjxOn4TTKvZ
	OcmQS9t3SCTzVD2ZU0ioWjHuv1Q7xDb27zt1cMehoXp4HIYZknDSow4mOojPaMBfpxA89P0viOZ
	tJ1NYmJxggZPfgEDOTL1P8hNMNEHX1dfCzdfpQMY0S9f/zk7LPWmM7Z9orOZkJ/RXU0flcIoSI8
	4RJAMoFkyYQ1DiQpKHfrktBdYWZAe4oVt+KaGL2C0KnkzxqPnxjDNQZWZpkhn1xI7FKvJakPuZO
	w5nPvEmlU6GhdMzmUvVC5mgSYiIacno2cCwONT2xkz8qOiqSN4MKmyC8+ylQ/2zjo3DfLuNTiam
	/uP4y8wzg8ggH8mWHYFBbP9Bby4A2HDofAIEukRSnPY=
X-Received: by 2002:a17:90b:258f:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8e0624c83mr538792a91.13.1797047628782;
        Fri, 11 Dec 2026 19:53:48 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:48 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] media: exynos-gsc: update the frame the selection was validated for
Date: Sat, 12 Dec 2026 12:53:20 +0900
Message-ID: <20261212035339.4046385-2-nirvanahyj@gmail.com>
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

gsc_m2m_s_selection() checks the rectangle with gsc_try_selection(),
which bounds it by the frame of the queue in s->type (OUTPUT: source
frame, CAPTURE: destination frame), but then picks the frame to update
by s->target: COMPOSE targets update the source frame and CROP targets
the destination frame.

For OUTPUT + CROP and CAPTURE + COMPOSE, the rectangle that was checked
against one frame is written into the other one. GStreamer's
v4l2convert sets a 1920x1080 crop on the OUTPUT queue for a 1920x1088
NV12 source; it ends up as the crop of a 1280x720 destination, the
scaler accesses memory past the end of the destination buffer and, as
exynos-iommu panics on a fault that no driver handles, the system goes
down:

  exynos-sysmmu 13e90000.sysmmu: 13e10000.video-scaler: [READ] PAGE FAULT occurred at 0x171000
  Kernel panic - not syncing: Unrecoverable System MMU Fault!

Update the frame of s->type, the one gsc_try_selection() checked. The
two other combinations (OUTPUT + COMPOSE, CAPTURE + CROP) already
updated that frame and do not change.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index 3c7cc00c9803..e8bd4d82ba3c 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -505,19 +505,18 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
 	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
 	case V4L2_SEL_TGT_COMPOSE:
-		frame = &ctx->s_frame;
-		break;
-
 	case V4L2_SEL_TGT_CROP_BOUNDS:
 	case V4L2_SEL_TGT_CROP:
 	case V4L2_SEL_TGT_CROP_DEFAULT:
-		frame = &ctx->d_frame;
 		break;
 
 	default:
 		return -EINVAL;
 	}
 
+	/* gsc_try_selection() checked the rectangle against this frame */
+	frame = V4L2_TYPE_IS_OUTPUT(s->type) ? &ctx->s_frame : &ctx->d_frame;
+
 	/* Check to see if scaling ratio is within supported range */
 	if (gsc_ctx_state_is_set(GSC_DST_FMT | GSC_SRC_FMT, ctx)) {
 		if (s->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
-- 
2.47.3


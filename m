Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047633;
	b=q66qyDuqbt8SYghMjrRqsl2BDjjiooz71rXNCQNdhWYMtQPwL37+RnbXbBf4V0HUvVXq
	 01pJiDOg8pKKI9BNEHs4+WaM6YVuHE9zNX4cU3Boj4A7LdW0R0XhEMYWSjcw8+FE87sHy
	 cGUrkyngs2j0oTwD7LK533xQCYE7U2ZeXHDY/gWyu8KQAWk9jxqo7HgRmgcGch8XYvoeX
	 N3130l9sbdndi7pu9HF+RfJU70EG1ox9Pqyoni2VfkORJsk58t/zy0Br4AWofbQPMbLMV
	 Eixba3o8/tVkTq+Oo/qn2qLpODUzWspYkWV6xlakC1lS9B3jt5iQzgFdRxnZBaca0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
	b=5Apo3Y0LrBIqU88WYZj3KT8IAV9To3RQQwJkvFG9RcxH9Uhcp+dF52lcGui7ZFhO4aHq
	 gGDTQTPvdQMiVJUtuGfUSGZ8DSSTSD4kUSKJYJUkJBWi+KTeHGKF7yleFJ2mcAiz/hBom
	 eVlAUcOhVcMjJLm1UTIm3XUKw8vwE+Jj2hYwTIK+lBJCodM2tr1sHku1ZR5giNpW5A9pq
	 rbCfQjT984MNPB6jXkL9666A5xcx5El0iEiOx0CTQ1oKhEqwlrS9QuUei+eab1I+jH+V2
	 ZC3XFUJaCfSGv71dotF0Q+/w6vNrUp3quSfzNs9gM/05jhSLWkTlq93Md576cmXBQ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqAJfoWd;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D20606A329
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D20606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqAJfoWd
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f066274caeso10676175ad.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047633; x=1797652433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
        b=QqAJfoWdp9jkG61EgNRX9lDakA+amqQp/j77f7Pc01gJDtUAnvTQ8OMvfUrsdFnubA
         drsRE2tojUJ9Kd+KxgKnZiWZERWFrDrlIoGhycNJn7cZkas3P3dZjL1HqqCRiq5FZER2
         ueXEGjcLrQ7Sg7AwPLfoYBSDVGIJwUlzCMvBjEnq93IV5HcDj+5RZDn6RmV2jmmrtbSW
         gkoDCjouak266wiO/swDfOqSsD8coTT6Wk/rv7j5FY/SegMJPIGvp4/uQqphBn8HvTpO
         Qn+ODE3M6Y2cnNS1JvSJV0g4KgST4bBbE/nlVOYnxccXE6IDBiv7eX2tIv/638AeTxtQ
         1NjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047633; x=1797652433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
        b=J6gIA4b9js8AShD54708i7AntpfDDNKHzrmF+wiYbOPpYnJGgMkMlTLtjFkpmujpoP
         mdzBeAt5gieQxsA+goT1Pz+vlcS6VHoCSvast3nO1V8xFdXIgeBnl6lkhSGocnEJU/xj
         ic+SfCL7wD01wimLV4k+E/8uWYAhY4ncNRv+sEDqGDjiUKTVK0LdyLVUSIxyz1YiCR1u
         2GBF9zf7/xMKLRw+c8bwvYBJ6/c22XKvr3Fk99J1dk7R5p5IXoc9C1j5fjSHOUEpAAXv
         8lyFNh5G6ZDq2PZqxW38TG9wqrB0m597ayPXOhD09Dm7AKfdkknmHAZ8fuupsVO9auI2
         Iz8Q==
X-Forwarded-Encrypted: i=1; AL+hErEfUgNCC2mJmDp37onF/Y4ipOgY8VJ0f06NLM1tSS6ww756FUiSYVV6LRAS6KaB8LTtph/X01MMGwINwJsEhWZjtw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4I3V5Wu+74hDHhuuT+sxh6UocSj4+O4ItoL1X7uzC53E+ftM+
	lBvBpeeSGLncFmNQEAweUQWrNN3kL+edrM/Ks/6picN/qmLeMeSs35Cq
X-Gm-Gg: AZFdTZeFCkue6sdrhq57M5g8SzkiC8NS9XPNx7FOSnqh0OdQR38G6riABGxs8F4ccq0
	X7FGiEV018Uphf5xd29KFoCcU3TADyM/58zKQHZQKuq/39W59f4hsBlci/yxeiLGqBXwjfWaxdq
	mZCAVLkoPx5io2Aq5Vr0RxYjIZMZvfEpHQqgoxRNQZg569pZploUT8PLm45VTUt00EQdSBGGNzJ
	uQSkjLSffsDY9IBKnCoT8H/woHbrx698moc1JQIa2YOcNEtbmWEc/LDQKFy5Wvq3q/bI1A8Qj3m
	uo1BefMLfueCOe2bjFUYJPlScI+jXZZisyv8Epl/zbYl7gbje8y3P8ADVf2qU3uv3ADW1CyTMUm
	WOgb93DK7QBrAKaS8ewlE5qab+23pmUW9jRaXwRnVR7b4JhjFs3dciSo8ycdHPSyVH0ClKF72wF
	bRxHLOo12+WxYU0hf/Wy5Ut/z8Nj0e+OrYr77BghTAnjwhPgBhM9ZrIMP5Fcdzd6rS2OLkoGG3R
	MU/6zSDLwJOhGZRJPuBAOu6RZ4fw0Q1+lyfQR6AqXAyObLAxUvhwNIj6OqX3QFKBws5XclfLJAJ
	xutMglTm0ethoJBZgkAyFxPUZVj2+fp3rT5MfGA7ZFiBVykbJw9WBj9Tl29X6Rc1
X-Received: by 2002:a17:903:3c2b:b0:2f4:7991:9dbc with SMTP id d9443c01a7336-2f47ba013dfmr41844645ad.42.1797047632713;
        Fri, 11 Dec 2026 19:53:52 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:52 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] media: exynos-gsc: use the single-planar selection types
Date: Sat, 12 Dec 2026 12:53:21 +0900
Message-ID: <20261212035339.4046385-3-nirvanahyj@gmail.com>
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

Since commit eaec420f530d ("[media] v4l2-ioctl/exynos: fix
G/S_SELECTION's type handling"), the selection ioctls pass the
single-planar buffer types to the driver. Two places in gsc-m2m.c
still expect the multi-planar ones:

- gsc_m2m_g_selection() looks the frame up with ctx_get_frame(), which
  only knows the _MPLANE types, so VIDIOC_G_SELECTION always fails with
  -EINVAL and logs "Wrong buffer/video queue type".
- gsc_m2m_s_selection() compares s->type with
  V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE to choose the direction of the
  scaler ratio check, so a source crop is checked as if it were the
  destination.

Pick the frame and the direction from the buffer type with
V4L2_TYPE_IS_OUTPUT().

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: eaec420f530d ("[media] v4l2-ioctl/exynos: fix G/S_SELECTION's type handling")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index e8bd4d82ba3c..d873ea53baf5 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -447,9 +447,7 @@ static int gsc_m2m_g_selection(struct file *file, void *fh,
 	    (s->type != V4L2_BUF_TYPE_VIDEO_OUTPUT))
 		return -EINVAL;
 
-	frame = ctx_get_frame(ctx, s->type);
-	if (IS_ERR(frame))
-		return PTR_ERR(frame);
+	frame = V4L2_TYPE_IS_OUTPUT(s->type) ? &ctx->s_frame : &ctx->d_frame;
 
 	switch (s->target) {
 	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
@@ -519,7 +517,7 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 
 	/* Check to see if scaling ratio is within supported range */
 	if (gsc_ctx_state_is_set(GSC_DST_FMT | GSC_SRC_FMT, ctx)) {
-		if (s->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
+		if (V4L2_TYPE_IS_OUTPUT(s->type)) {
 			ret = gsc_check_scaler_ratio(variant, sel.r.width,
 				sel.r.height, ctx->d_frame.crop.width,
 				ctx->d_frame.crop.height,
-- 
2.47.3


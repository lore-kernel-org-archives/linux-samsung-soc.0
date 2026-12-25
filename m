Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216873;
	b=wzPMSdMgxMwqlW77IAKXuOXFTTmM9rF1xooLMQFeVN157wm19IduSe3xMYCqH7zman5o
	 Jma4B76jwyFvgzp7LtYqKCkGny1ZpDKHJYZ2qyJJCUZLs1zqTSM8KI0buQF5jtbe6g0uj
	 h6XPwBEbRJjPN0A30FwtDbK01q72+iei+oneKCR78SCCTggG4WlEIu6cVQ80Dm/L837jz
	 D1JHnfp/jcH5Jw4cF91BAxEFHmacTX1zAcVEwZcxkYVj6HkWeLu1nIbMpgHHJWKbbWtTg
	 sWKnnfi1NZOBTaMmtQXvHiy+4kgn7cdrJoGhE1YMWW4atYPXIpGMeEYWBnHdwmrgqCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SPMEDNQV1/kid3y11Ph6f4Nu49dghB7x/MfK6D530s8=;
	b=h4rNBo7T6UX6prKYvj1aSW57GxG4FK6x75sULP2B1bMnhKlysSC8Jx1hkrv18ml2Ig9w
	 FS2jWOJp3Z25HDecxmrNs6/mtA9xw0ZsGjjmPzRph6YgSpA2MnMg821SHU0P7fal84Ugn
	 L2XC3DMn6VvpOZ9yYWwvypEG9tSPT3yKZy9geG923EBk39DAao1+A7oSNHBGKZ2oMWiWt
	 W9tvro9/FnpA0X/o6j0sFyZQhabGpjM7Z3ztWkcFKZku+S5etw8IA4i5SIXnEy9S9VScb
	 flr4L5XTLqOmK8MwZvDMH8m11GX6/ZYC3jjJrXIBvn14L0JkLh/UVYZ8OKVcDtHUC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t152CGQj;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C42B606A321
	for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 16:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C42B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t152CGQj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso31344685e9.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 08:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798216872; x=1798821672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPMEDNQV1/kid3y11Ph6f4Nu49dghB7x/MfK6D530s8=;
        b=t152CGQjzCFpwawaDYdiqfF4g0HzhuhDWUw/TuBFHIiFjEz2ndlB72SouQt0xHQzzh
         RnAGFIMoCdY0lrr9WZUmRczUhmpaGsceUAsT0mSt28Bpt1wfP7OL2OUxKV+sDstmkNGc
         6K+culHa64b3y8awOmkwfE0LMAMnMwItYU5Y4Jdcw+bdXbAmSFAfH77T3JdT7+xF8tzt
         /lKksmfwWz9Q2Ok4RxzjDBglyrfuPNiMMJ8h/kNx+veR/qau2C0zKgT6W6ZyEj7HLL4h
         jxuQuDqGceN3pvYRckPBLz64L+/YKHj/GbHC8KJfNcEQ+kwPPHMWV9a6f4z3qIG/6TcR
         MYrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216872; x=1798821672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPMEDNQV1/kid3y11Ph6f4Nu49dghB7x/MfK6D530s8=;
        b=zroihk4H+E2XQzikII24waRv7H+kd9mFBkw2I20pQy+xP4g1V56r4ZTgoZuHoNYX/E
         k2gdAnx3eoUqSKL+9+n1GJSKx/ihF5nqtvI0Ko+fa8qMPsfs7OxNHhtU8RCtbtDHlDD8
         moLyKJmjeMS7eSKcLlJvT7/96S5M9R2lyI2rKjXm/7po1Qv/z+8QFwfCrOzJ7Zx7fTHm
         AU9FdBlTe2T/89NIIm3WCNRo2iMtMHOJhqJrO3MmsargK/x3zYFRslSJroQ65de+sKZ6
         r4GDeERcUra7/xrMK+HSomR2ytA2B/bTlD5Puk3JDlXJI72a1UlYXlM0ggX1uxUAHU3A
         MS7A==
X-Forwarded-Encrypted: i=1; AL+hErG5sS8aXtZ6B/nya/jm/MqYuVIK3M7l9KVJSD2yn5WfLKvozJ1cVtG9YjfxV6bbvpIiEZtRGjzVxag19w9nk8Ykmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBT2P7dCJ6VUP9UzF6R5DPANdXDicbPI7D/PDqX7yJrnJZ+8Ja
	FC/sre7niVVERSNkosH7QYASUrquwfvxnoORP4nWT6wbBwcjXO0LFWba
X-Gm-Gg: AZFdTZdUUkBCbBvOZzTzzedFAiQtok+mmpQGDjD4bJFe2wdMgGKurykTIEvpl2bwABY
	V1mmi0VmPZH2zGMWarm2w64aNhIN2bKzRGneXFx1/bOQRhvWCb+Ih3ZOGUk6thjRuFxFddJH/j1
	7toNNqI+T/mwfyyDezmywxsM1WQ0JM7lkC8EHdnpoikKn5ZCZBv8I8ZiZio0n7tb/RuFPgvYVSU
	+cREJAMiiKpsIqi9PPlkiXneUui5/mjZZL37vSb/Q5eIOfHuvZW87rSQDQDQA9rrD7j+ChfVfkA
	7ZjVlwfxYLvtVJRq8T3acXeVODtF4hxFnwiJmqLuFNzdktQmZiJaL/vgj0FbnZhAotVJ5wZM0p3
	wwwx646NDwmfHOqKnsvIMfL0DZnKAb9X+wiXfCZwIC5H6ckMJuWFne3yN6FPKsAz1kVYyvZVDgt
	j5jeMw8RF8B37xZntZ0yQHAJA6s+aQiofvm7i1LBQ0Lm/1m+HsURLZhnsTjBWYOgnqcHqjK9c+J
	AtZxK5RP80SPgt8vjycWJ6aJao+b8+xg/lynus0/uI+xXZSqbpPOs8jB/CLcE0jctAVZMlAmqAL
	/pfYKqBASKZ5cUZkJr9wMZbwoK9BLKSOgz0DVA==
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr217153075e9.12.1798216871882;
        Fri, 25 Dec 2026 08:41:11 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:41:11 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org,
	inki.dae@samsung.com,
	lyude.paul@maintainer.cc
Cc: nouveau@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	mail@taterr.org
Subject: [PATCH 2/2] drm/nouveau: Replace create_singlethread_workqueue with alloc_ordered_workqueue
Date: Fri, 25 Dec 2026 18:40:03 +0200
Message-ID: <20261225164003.53845-3-mail@taterr.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225164003.53845-1-mail@taterr.org>
References: <20261225164003.53845-1-mail@taterr.org>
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

create_singlethread_workqueue() is deprecated. Replace it with

alloc_ordered_workqueue().

The nvkm-disp workqueue processes display hotplug and event work

triggered from IRQ context. It is not part of the memory reclaim

path, so it does not require a rescuer thread. Use flags=0.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
index d44c4316a578..eb812e4ceafb 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c
@@ -249,7 +249,7 @@ nvkm_disp_new_(const struct nvkm_disp_func *func, struct nvkm_device *device,
 	}
 
 	if (func->super) {
-		disp->super.wq = create_singlethread_workqueue("nvkm-disp");
+		disp->super.wq = alloc_ordered_workqueue("nvkm-disp", 0);
 		if (!disp->super.wq)
 			return -ENOMEM;
 
-- 
2.56.1


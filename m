Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448286;
	b=zmXTf4/8rluAcfKr1yyy/M2e1xCzGtKEa5VAeStaWEAK3UyKA3tXJIlrk00v1Tg1IhkY
	 FHUYE75ZadxIMnx7FZqYlsrQ1kF6xhnfvLBSt2KUspVnGfkFemUV6PCFtQs0dPQitugnm
	 CD1ytGM7Q1EP/demfWnQmG0VA/pjKScDpOoACfX5n4SBSwSxKqIFzNHZrFscBTjxU15bs
	 AcNJEIwXI9ZQE0Ir/EDBJtfurbGXtmfp253OHsiORWrJ9bNUqYXCP/WMQcfE4KCFHjkv/
	 XOYJ43qep2HoNepEr3qAlFC0D52yGqiHOKVd0VqPfhoPjwFEER2ushYpB67wEB4mRaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
	b=hULowP1JZDTlZdGeAWA50mOUdeYRkRhSnnNYjkTRvffvlOjmeCrwNIZpNIp7UcWAYoLk
	 0iS2LXQ7ciG2NYDkE0vBdT+n9y0uVQ5LBtnSQBjZUGZ/o0TLIZ0tPJ6uOxjxuDQ0l8Jkq
	 TdJG6nWLz5vrQX9ErRiYdVHUUDr+PANIBu59ezCbJTusmKsxFV564yBkNOnZEH8/Q8aZm
	 1jA9p8H4GzA6CXjJW+GcXTXBYyYHfDmaMW7D7fvhn1Ad7icX/xqRBDcq+jpqJpCZXbFP2
	 mkefkaNtBJlgVN4FtFH3Z8kGaJfRqyHceG8ZdS3d97ylP4WOJBup/qH0Wc+PbeIkq6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaMuz2qV;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D813F606A31D
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 19:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D813F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaMuz2qV
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f01f296937so18057615ad.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448285; x=1798053085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
        b=KaMuz2qV2tGLiZz8eHcH4v4uwmE0b2/KmHtnsc5cvQC8MdLOTHZuL6Iqx8X+Xp3K4E
         vx1mTilrgqJ/kopvhx+qNPhhEtEZodjAbrA5xEV3FeWgrGbgDY50j3xzLsGqQUfe8/+b
         eFJUx2axHP0Ju9M92JjD4M3jJdDoqdYHo2bE4Us/68J5BW0FSfc60VtLEXPRuwiWjYEd
         GothAYa4vjokJQtFqLv9Y6QyoSgDAQmn7LFaSNvMHChE9wUINriPA6stareQqPi54B/l
         e6OeUbBfg49j2QI878qGM/DqozXeH3h1PADj1KQtJ2P/RXLi+7Gc8F9zROwDAdzNOc1Y
         8pEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448285; x=1798053085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
        b=f+ef4yYOZQeat8r96r3W/pm4kioAmY0TJ1uCZ28l/m8s6+vVO+m00cV5kb193t20+p
         zpxDcPu1/BuPGtKY4iSppZUwSou2F2d3zhu29T5u+gmjBnyksiWosBcvAozrknGZuyXQ
         YTsu6iE6Xzc6bpAoSwYCp5ujqV+7lz39VBGit4D4DLwLL6nFOLq9jbK6BTbmPqc+HB1d
         bgyYSx+WsWIPHXYKiNfzgEHdLDcyNCVMhNsfp4Gp1mlbcb7FqstOmHZvIGjXigkIKA2/
         FaWKE2ebyr4C96wJy1m76C8npJJJ+S8tk1+hCgWnqqjx2ytf55HJtI7SLaj4onRMGEyY
         5XLA==
X-Forwarded-Encrypted: i=1; AL+hErG/ohHAzfvlTHnPKYRtKQq6X9uzR93TA7/eOPwmfM02fvvxBw1z/zF+D1l7zxTzcDgZDaZJ4Kdlhn+BUnOADyVh1g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXsNKc0LxfCa3lpkdIsH0Fq9qdBk/uOu+8aUA0YvicTZXVId9R
	C6EKe+S7VWaX5niB8bKGXwlvouFEcjS284A2xP3D66ykCymoTFBRTpw=
X-Gm-Gg: AZFdTZdST+CNP6PZ8lichH06h7ktWBfV59l/k9OouA+ZFK1IVgSy/mg/Su4pIpYmQED
	WnRn8dkJ0lCTuk34G9vPg6oQPTUM/KzwZ0tEai4QScg7QtQywG2UWndbbzZkRgQRRlz3B/LoZqU
	ViDlNz7nx66qQftT9yce/2DwZYJxAt4XvoVR6UoMwA+MsOAuro+qmiM7DA3zlUGmp6ZEuuzsWI6
	LzfjExORHQpElNIQgKncmO0JyNRW3SzOMmO89cOeWlR2/9Lu8MFLvYwTFkhNd/kM1yJLdG/NBsF
	GOVf1C6y1MDm9zGBL7WhaNfknwYzqZFgHdDBFzgcoY6ePlEFuB4+uXNBI7Zwcgunj1IS2NEej3B
	jFfi6p1jkew/vS6ZdLHvIXNQyzjZCFJhFL3cGFZwb8zV5jNendkXQFMQZirr6n/VI+oEPgSPAdJ
	gBxOAOVUs161wmNdoPKgG338Ih6JrmNLjRjA6vW+os+JBwbpf2DQTnUeGAjiCNY4V4zkj3UI8lW
	3ER52Pgf7wcDNcsj9dJnwBDQvPwfRsMq1P8gNtHOfo4C6KvhodIc9g4tevFYeSBroWAh4cxzNAQ
	HFV0d4FI5A06LMVBCHAVmTSctE8t93Jw0H55DEGdG7QpPbbLMd6IlQW/npZWyrM4bX0UOcpNP1i
	0HPQvRkTPQrPfmVuC3vzoPajAdr5n4lOMq6Y=
X-Received: by 2002:a17:902:f645:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f51ff8d21fmr36677525ad.38.1797448285063;
        Wed, 16 Dec 2026 11:11:25 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm55784375ad.9.2026.12.16.11.11.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:11:24 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: g2d: fix GEM object leak on repeated buffer register
Date: Thu, 17 Dec 2026 03:11:17 +0800
Message-ID: <rc-300c-20261202-vc-245-ee4c8ef8d715@gmail.com>
X-Mailer: git-send-email 2.50.1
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

g2d_check_reg_offset() lets a cmdlist set the same buffer register,
e.g. G2D_PAT_BASE_ADDR, more than once. g2d_map_cmdlist_gem() takes a
GEM reference for each entry but stores it in buf_info->obj[reg_type],
so each repeat overwrites the reference stored before it, and
g2d_unmap_cmdlist_gem() puts only the one stored last. The overwritten
objects keep their reference and are never freed, even after their
handles and the DRM file are closed. Any user who can open the render
node can repeat this with DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST and leak GEM
buffers without bound. The Sashiko AI review bot reported this leak in
July 2026, in reply to Pengpeng Hou's patch that bounds cmd_buf_nr by
MAX_REG_TYPE_NR; that bound alone still accepts repeated entries.

Reject a buffer register that is already set in the same cmdlist,
before any reference is taken. The kernel appends the only
G2D_BITBLT_START after all buffer entries, so a repeated buffer
register has no use. This also limits the buffer entries to
MAX_REG_TYPE_NR, which keeps buf_info->reg_types[] in bounds.

Fixes: 9963cb6ef9e6 ("drm/exynos: Deal with g2d buffer info more efficiently")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260722040832.80135-1-pengpeng@iscas.ac.cn/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM=y CONFIG_DRM_EXYNOS=y CONFIG_DRM_EXYNOS_G2D=y (object only, no new warnings).
Not runtime-tested.
Trigger: any process that can open the Exynos DRM render node (kernel built with CONFIG_DRM_EXYNOS_G2D=y, on a board whose G2D is bound, e.g. Exynos4412) calls DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST with the same buffer register twice, e.g. two G2D_PAT_BASE_ADDR entries.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..df7081597260 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1026,6 +1026,7 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 				int nr, bool for_addr)
 {
 	struct g2d_cmdlist *cmdlist = node->cmdlist;
+	unsigned long buf_mask = 0;
 	int reg_offset;
 	int index;
 	int i;
@@ -1056,6 +1057,11 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 
 			reg_type = g2d_get_reg_type(g2d, reg_offset);
 
+			/* each buffer register can be set only once */
+			if (buf_mask & BIT(reg_type))
+				goto err;
+			buf_mask |= BIT(reg_type);
+
 			/* check userptr buffer type. */
 			if ((cmdlist->data[index] & ~0x7fffffff) >> 31) {
 				buf_info->types[reg_type] = BUF_TYPE_USERPTR;

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a

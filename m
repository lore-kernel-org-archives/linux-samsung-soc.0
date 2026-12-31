Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720118;
	b=ULGAhouskb/ObwGceWEf8Enqx/t1kUeRd2HvkIwsL1mice0U0XDCne8IwHlbPQJH1+aE
	 SLRM37R3G8Q5WA3P42rAHxqOEjwMccnRCbbQvwejDZwsYDIxfbRMfLVwiJASQPoZi5TXd
	 WJ4qrg90dNBFWM6N9sWN5CM3ICrkap9QQqMgP/TlCeo/w0RCvmQfdeHiekzv2RtXDN2f6
	 UC+01G4PqVqFIEEkGO9aAZOX1WIS4GgYlt3cnS7ootZcB8JEYZ4uxg2M+3WjqVtMdGJNf
	 Xa+PhiQ1y/0MGl77G3JBjEJe0kkhWj1VjVQfdtjQ1znAiaM45IgW7XIG+CqT7ssiSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QWCKCv1AoifGVSZt5P6AjUGbMBLyDFIBuH3nRf5F+g4=;
	b=u3u2/IA7gMKI2KBTgKOjX3VNRhDg64HfijKZfy4AX9XRYn+tKlX17tXK3FQ4JeNEKu+l
	 UINu5d0UpOC0i+io2rrIiENKyqIBxB4N+1Kt3cH4CYEfW1OkxAs4fKNGy5BgmPRjVMBp+
	 BeFPHu36EX58jzRATW6chUKhNlxBS7Y9zylKT+xT5gC5e8FyaCDnbbFAJV7gsbUXGpFZO
	 pCqlX306ZKWRvrQIs7l/e0ElEzCbPvtU1FtRgMcb43cfBk4JEVqIJCNNYMTeC/0lbM2mG
	 V/8EeqAaZ3zi86OIusydED8Los0r4a3LyzP7c8WqGjgPi1nnV8I0PzEyyshXYvPOWEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gj1i+xis;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5515A606A31F
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 12:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5515A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gj1i+xis
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f843a0e381so16411715ad.3
        for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 04:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798720117; x=1799324917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QWCKCv1AoifGVSZt5P6AjUGbMBLyDFIBuH3nRf5F+g4=;
        b=Gj1i+xisNBhsfheuZWyZ+Ob9ZdJXzAT2k3GjHbGXz6XmyqN8weUC6T/3E7sMyzeg+2
         fA3Cvvr69V1iI8oxMuI1w8cy9nRt+VuNrzHzNE2SN39HFgNVbgxb0w4vtEgb38MV9FmV
         p+I4+IaBQJkiL2i0bzW1caCu+Pzw8NTitUvRL6MZ2JftIEZS2QNu+n+Asg6KidGzoBT+
         EVvSf7dyJv0Vro0to5cliISgARdn1A5+qwWACCjbHp5V6WFMPSj04UGeKmJWDD7evL5X
         C1sH2MEIZI0tuO+C9ZDBTbna5qAXZ3PydgXXyt/rrgaJ6bJ7LGpoekydmyMwykE8FIoA
         rJQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720117; x=1799324917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QWCKCv1AoifGVSZt5P6AjUGbMBLyDFIBuH3nRf5F+g4=;
        b=0kvRwhTJpfMxuJI7q9jiWQPdi0/KlqR9hMWD5EU9lC7s+u0w1U8UobM6YeqYHNqQK2
         ZD+RGg6mmD/FR94cp/FWmgKoQ0X6AsZ2IavjuAQRASPxLFPe17zmtcp+60SZPsSjEoJH
         2/30wH5VxCjmKFxyfGviA+H/gveBm/bslYUq7jfuixV4GmmisYl6+x/ogNkbnxlf1YiE
         jS5YKm9qBMg32Y0JB7GE3Dh8/+kli4Dmzev+dqoct6vEUUR/cvK6icY2b5BQNAY+AZUd
         H5DgHmeOXhELPTJJ3s+fBOd17PKl39cVX5dnVNLj4yetj0mzAfcWZ+d6q0Ew9o7/5Bm6
         Ayxw==
X-Forwarded-Encrypted: i=1; AL+hErFSlp8grcFstXY+5ud+9sonUZmEhW/Gty1CBWFIrAv/jYTResWM0TRNZYF3TjdTRa7ci9laxasJCiWlRWI7Bb2XHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgWSjHOoCENXjLekHOp577jK3xRVF8/GPiRRlMFAwMJNY9SrMj
	plG9TsDvh1lVAe2IfRzryjLraMo9FYFOtYxhqtONKpVni3AbhGMHlGdE
X-Gm-Gg: AZFdTZfABjlKMTLPP+8Wo1e5HWd6YyZk5GTPODMVwUonSc7Z+/fZLmRaRTTQML1Ul3P
	mauQ9xuQcq2IDol60knuTiOCh8RRI+ToZWHuFDHmEGMia8tfkbRd2R2c0gP8o8jRqzdx45P0k7g
	k0T18gB+XesD5AUN/vVRU9PVDDIDvK94p0lK04JI5zGkBxxv0jgsyVQPB4pz7yWiLZlNd9R8EIE
	N1TaXL1y+sH60FS9WQOGCOzACXTCXJFWgYQicNwVDX6bUb84VQxhddiNEV6MuZHxy/WR+AKXDTt
	C+YLlxUrgKZgZ8SZyYLnk+r6vcSUEfeOKFylhzETsqfvEwjH7P93rNExivsBtAFik+ecD0e3JkC
	T5L8UaSLQc79CCDG0KZ3JtO5iwWjApC6pH4sWNvwjRGzjQZWoiPE4sL6edsUg2r0/U40/9TaOot
	3JmlyUsSojSsloe1GsyEanpcn0p5+CjOfYqhoSF/RbNmHIMvLUKQ+4ppcPrSg1j1wYMwMPQnR67
	EedF7Xf/d6QH+mFiHbzSel87k+CqeVSA81v2+RB0tp4Yipm1etTxcdTK+9C4SWjPebUTBxdDE1n
	sVcqEkC3KuOb36zfZpT0sH+8awXfMbZn7rWllqNFdNPo/c+w6sY7IXSxTr2xhsqisSrSx+mljyI
	f+/V4qdo40l9FtF8rQcVwxozRfg==
X-Received: by 2002:a17:902:ef52:b0:2f7:7005:cfd9 with SMTP id d9443c01a7336-2f772128cabmr232013575ad.33.1798720117490;
        Thu, 31 Dec 2026 04:28:37 -0800 (PST)
Received: from mika-pc.. (n49-191-103-189.mrk1.qld.optusnet.com.au. [49.191.103.189])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76c346984sm200633305ad.43.2026.12.31.04.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:28:36 -0800 (PST)
From: Michael Vowles <michaelvowles571@gmail.com>
To: boris.brezillon@collabora.com,
	robh@kernel.org,
	steven.price@arm.com,
	adrian.larumbe@collabora.com
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	peter.griffin@linaro.org,
	andre.draszik@linaro.org,
	tudor.ambarus@linaro.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Michael Vowles <michaelvowles571@gmail.com>
Subject: [PATCH] drm/panfrost: Add support for Mali-G78
Date: Thu, 31 Dec 2026 22:28:12 +1000
Message-ID: <20261231122812.32826-1-michaelvowles571@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Mali-G78 is a Valhall v9 GPU that uses the Job Manager, like the already
supported G57 and G68. It is found in the Google Tensor (gs101) SoC, among
others.

GPU_ID reads 0x9202 on this hardware. The table entry uses 0x9002, as
panfrost_model_cmp() masks out the minor architecture version and the
architecture revision before comparing IDs.

Take the list of hardware issues from Arm's GPL kbase driver, where the G78
is called tBEx. All revisions need the TTRX_2968_TTRX_3162 workaround, and
r0p0 also has TTRX_3485. Unlike G57, G78 is not affected by TTRX_3076. The
features tracked by panfrost are the same as for G57.

panfrost has no workaround for TTRX_3485 yet, so on r0p0 the flag only
records the issue. The r0p1 GPU used for testing is not affected by it.

Tested on a Google Pixel 6a (G78 r0p1, 20 cores) running a 7.0.6 kernel
with out-of-tree gs101 platform support, using the same model, feature and
issue definitions. OpenGL ES rendering works in an offscreen test and in a
Wayland desktop session. On the drm-misc-next tree, this patch was only
compiled.

This patch and its description were prepared with an AI coding assistant
(Claude), which compared the issue lists, wrote the table entries and ran
the tests on the phone.

Signed-off-by: Michael Vowles <michaelvowles571@gmail.com>
---
 drivers/gpu/drm/panfrost/panfrost_features.h |  2 ++
 drivers/gpu/drm/panfrost/panfrost_gpu.c      |  3 +++
 drivers/gpu/drm/panfrost/panfrost_issues.h   | 10 ++++++++++
 3 files changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/panfrost/panfrost_features.h b/drivers/gpu/drm/panfrost/panfrost_features.h
index 34c6584..faf7c10 100644
--- a/drivers/gpu/drm/panfrost/panfrost_features.h
+++ b/drivers/gpu/drm/panfrost/panfrost_features.h
@@ -123,6 +123,8 @@ enum panfrost_hw_feature {
 
 #define hw_features_g68 hw_features_g57
 
+#define hw_features_g78 hw_features_g57
+
 static inline bool panfrost_has_hw_feature(struct panfrost_device *pfdev,
 					   enum panfrost_hw_feature feat)
 {
diff --git a/drivers/gpu/drm/panfrost/panfrost_gpu.c b/drivers/gpu/drm/panfrost/panfrost_gpu.c
index 6081b27..2c54f86 100644
--- a/drivers/gpu/drm/panfrost/panfrost_gpu.c
+++ b/drivers/gpu/drm/panfrost/panfrost_gpu.c
@@ -245,6 +245,9 @@ static const struct panfrost_model gpu_models[] = {
 
 	GPU_MODEL(g68, 0x9004,
 		  GPU_REV(g68, 1, 0), GPU_REV(g68, 1, 1)),
+
+	GPU_MODEL(g78, 0x9002,
+		  GPU_REV(g78, 0, 0), GPU_REV(g78, 0, 1), GPU_REV(g78, 1, 0)),
 	{0},
 };
 
diff --git a/drivers/gpu/drm/panfrost/panfrost_issues.h b/drivers/gpu/drm/panfrost/panfrost_issues.h
index dd39946..117a250 100644
--- a/drivers/gpu/drm/panfrost/panfrost_issues.h
+++ b/drivers/gpu/drm/panfrost/panfrost_issues.h
@@ -273,6 +273,16 @@ enum panfrost_hw_issue {
 
 #define hw_issues_g68_r1p1 0
 
+#define hw_issues_g78 (\
+	BIT_ULL(HW_ISSUE_TTRX_2968_TTRX_3162))
+
+#define hw_issues_g78_r0p0 (\
+	BIT_ULL(HW_ISSUE_TTRX_3485))
+
+#define hw_issues_g78_r0p1 0
+
+#define hw_issues_g78_r1p0 0
+
 static inline bool panfrost_has_hw_issue(const struct panfrost_device *pfdev,
 					 enum panfrost_hw_issue issue)
 {
--
2.43.0

base-commit: f29e86608869f1f784b3572221dfd01fff8a64e8

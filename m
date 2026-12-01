Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138535;
	b=TnaSSWztMIsG2xAcd/WUr46bUGOe+ytcR7vnPOfVuqAnnZGFpq/Wc0NLrxB4Ljsh5jkD
	 +diTMaX0dNzVq76p6tqr/30XRy/JKYTXLwTIu+ofNdkb5BgJvAEzt7ESQmx8+aC7V2p1T
	 jKMlYi2h97ZvBxOtA1L67dh+rUleXtJt0hF1EvdGvZdTf6/pH1ABQwslp8pMa958Tjbk6
	 JDsoCFTsnyWYZIGdbcS1RPhQSjMIXP/A/PJlYoiGAMhQcwqIe/HPormeM9q1cro1OI6OS
	 s7o4+YjWqksMK7KxJqoYzHR4a+cqp54AlZFgOZcPLR6eJHZAFN5PERPx8OL4T81Ce1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138535;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=02LdeI9VZj6R9HuzbNS9An6RP9YRSirkwxgo7sR2jqs=;
	b=OMLDqyH8S+rGQewvsX13d5yWxxmhsjDocBH5aPrYS1PE0HhD+ebfXeLRC/ZJ3aFArJXP
	 V7R4kGhhLSsRN9MBuobccUWVmKw4b0BCpQf17N5/h/0kBaRdGDsHDm1MDVpfsAxVCC3T2
	 nGyhEbLE9Zvz24YdJlM3akDq9XoWNr0C+iaihKufgbjz6FgNVhNGxh+9RKdisptsLYPWP
	 5Sfj/r6Y56uJvbYkelsl2FsO8NE1cSNTdSnwdvOZNSlYeVlKjS/pO1iP1FT17ImnKLGWB
	 P8anxSDUsGxHT+AQNlLCg4L+dAI/kNOI6bxLOoxzx0wIzJF8b56LvYCptfvRI5qzZ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sCWTqyYL;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307FD606A339;
	Tue,  1 Dec 2026 15:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307FD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sCWTqyYL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796138522; bh=02LdeI9VZj6R9HuzbNS9An6RP9YRSirkwxgo7sR2jqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sCWTqyYLEbAjuYN82UhPEnu86AgUAyJis+f1zZmgL5kQPk19nHth0eBlZ1dC28sXJ
	 lmI+D0EWsnn5eiCTkBQb82BKcm2e6b1qYjMc4g2zFF0rOdrPbAYjwasASxygggHeAd
	 698E35uV62/44ChoFlPW9p97ZDw4A7nCIb386E48=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 57BA24BC; Tue, 01 Dec 2026 23:21:59 +0800
X-QQ-mid: xmsmtpt1796138519t8ei1ngx9
Message-ID: <tencent_838D8DF405EB12488C571A1A433893CC6107@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNzn2iEsSM8nhBAB+ckCxHuzNW5mhhrYfVUKtKj/ZjuJlfFWQhHShq
	 RO1qfGDBDXcpqemAOdS0BlldOQgjr6WBRs7RF/QGm01QXFERvT+LyDUqK2BqlAVtuagtDS7kIO69
	 QR6lCd4v0qS86dc/ka3CEmerfgBOtNfEhr3698scuM2Sj8ObVS1z6Bec2WPGZLuXmutRPjKJumxM
	 v1WuB4FCwG3OGGePh3ycS9mtxG76NlTZDp0Vt2y5PwpceoVQ7tNlXng8tz/DftcL3PmimYShhEie
	 BTITvMPSTk6gh1u7DmW03Hmi+BiW05RAUI9WYh+dvO45JR23iSImwYGmaYcWBBuOrbqW1CWLniSH
	 oFM6VU0uldFbfsoBEEgI6rMIbpZ7vywV3Pc7mQbCAZ1lx6bgk/WXAssD6nfHZw6jVqqs+qrPrVhb
	 V9BFASFB3W/GboAhvnGQrPZKEx9wdpkbUAWj5Y323ul+V/QPnN7/ABuCNiujqI8B5ICwBVoA6xLt
	 ZqjTOG8zM/Q1nFE7V7yEjt4+fOWMh6h5M6jLLJo7u76otdhQ27IT72ulsS28OMZaCy8JW758QKoJ
	 Xp1UiicxtlqRI2dMzzqjoDWdaHVOQO7MMKE9acx/8ZKYybPagaQ2i02nqnVVVUev/i0e+SNb7cLN
	 4nCMZfuGNnJ5xMy8a0sFkEkkAppxIGSTYVvoHh8q9D6qF9WS21hkBmrqVSkJW5VHGj+/LILV7Lay
	 +XQXwiIJBFh1kAkhC1mZ4Jlpw1nSxm8vJesoOSsocBoJfWLLeW3sbuFWF2XSHXy0fthtajU8HpM/
	 cOPjSdHtevpbCSInKwOSSmXgeAaA2SMIwP9iz30wWLeNUpUY9dhvHIkabxjJ/clIfPUjwFzCCSMo
	 39DS8MBTqcRBX8pEwPDFNzoU63Z/WqTAV7eOQS/fW31589SbBXO276stzWbMYIuUs8kjR8EIfxy+
	 kCmsDfENJcvf5fbcmzwtCa3uGZeYPej68gH9mkcC4iBIW8y6s/kjNhrkdKx7halJuIk3sq1eQGv8
	 iGI33Ze1HRecIPsQCDICCWDxaQ8B4DDqd6ehcWoZ2uLCF0Isf0ofE5bvG4N4Uc1KoMznh0Y+QTC+
	 2p4IoP
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Lin Huiyi <xinghui79@qq.com>
To: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH v2] media: exynos4-is: fimc: Fix reading uninitialized plane sizes
Date: Tue,  1 Dec 2026 23:21:56 +0800
X-OQ-MSGID: <20261201152156.769873-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_3AEB0A8D1E5C4AA6AE465EFAB4B504E4D606@qq.com>
References: <tencent_3AEB0A8D1E5C4AA6AE465EFAB4B504E4D606@qq.com>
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

fimc_get_sensor_frame_desc() takes a 'try' argument that selects between
set_frame_desc() and get_frame_desc(), so a function named after the
"get" operation also performs the "set" one and two very different
contracts end up in a single place:

 - set_frame_desc() lets the sensor adjust the descriptor to its
   capabilities.  s5c73m3_oif_set_frame_desc(), the only implementation
   in the tree, sets entry[0].length to a fixed value and derives
   entry[1].length from the value passed in (max_t(fd->entry[1].length,
   S5C73M3_EMBEDDED_DATA_MAXLEN)), so the caller has to provide
   initialised plane sizes.

 - get_frame_desc() fills the descriptor in completely, so the incoming
   plane sizes are irrelevant.

set_frame_desc() is therefore the operation computing the layout for a
requested size, which both TRY_FMT and S_FMT need, while
get_frame_desc() only reads back what the sensor stored.  The old code
called the first one for TRY_FMT and the second one for S_FMT, so an
application that skipped TRY_FMT was handed back the zero-initialised
descriptor and had no plane sizes to size its buffers from.

fimc_pipeline_validate() additionally calls the helper with try == false
and passes an uninitialised stack array, yet the pre-fill loop runs
unconditionally and reads plane_fmt[].sizeimage before the sensor had any
chance to fill it in.  That is an uninitialised stack read.

Split the helper into fimc_set_sensor_frame_desc() and
fimc_get_sensor_frame_desc(), drop the 'try' argument from both, and move
the common validation into fimc_update_plane_sizes().  Only the set
variant pre-fills the descriptor and it is now used for both TRY_FMT and
S_FMT, while the get variant hands the sensor an empty descriptor and is
left with fimc_pipeline_validate().

Changes since v1:
- Split the helper into separate set and get functions instead of
  choosing the operation with the 'try' argument, as suggested by Hans
  Verkuil.  TRY_FMT and S_FMT now both use the set variant, since that is
  the one computing the layout; the previous version kept the original
  set/get assignment.

Suggested-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
Hi Hans,

thanks for the review.  I split the helper the way you suggested:
fimc_set_sensor_frame_desc() only calls set_frame_desc() and pre-fills
the descriptor, fimc_get_sensor_frame_desc() only calls
get_frame_desc() and hands the sensor an empty descriptor.  The common
validation moved into fimc_update_plane_sizes(), and both functions lost
the 'try' argument.

For "call the correct function": TRY_FMT and S_FMT both use
fimc_set_sensor_frame_desc() now.  set_frame_desc() is the operation that
computes the layout from the requested size -- s5c73m3_oif_set_frame_desc()
doesn't touch the hardware, it stores the result in its own state.
get_frame_desc() only reads that back, and it returns the zero-initialised
descriptor when S_FMT is called without a preceding TRY_FMT, leaving the
application without plane sizes to allocate buffers from.  So
get_frame_desc() is kept for fimc_pipeline_validate(), where reading back
is exactly what is wanted.

I'm aware this changes S_FMT behaviour when TRY_FMT was skipped, so I'd
rather flag it explicitly than do it silently.

Testing: I have no Exynos4 hardware, so this is compile-tested only
(COMPILE_TEST=y, W=1) plus reading the set and get implementations in
the tree.  Testing on real hardware would be very welcome.
 .../samsung/exynos4-is/fimc-capture.c         | 89 +++++++++++++------
 1 file changed, 64 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos4-is/fimc-capture.c b/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
index 8d7e7b1905..8c08875d99 100644
--- a/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
+++ b/drivers/media/platform/samsung/exynos4-is/fimc-capture.c
@@ -841,18 +841,48 @@ static int fimc_pipeline_try_format(struct fimc_ctx *ctx,
 	return 0;
 }
 
+/*
+ * Validate the frame descriptor returned by the sensor and copy the plane
+ * sizes back to the caller.
+ */
+static int fimc_update_plane_sizes(struct v4l2_subdev *sensor,
+				   struct v4l2_plane_pix_format *plane_fmt,
+				   unsigned int num_planes,
+				   struct v4l2_mbus_frame_desc *fd)
+{
+	int i;
+
+	if (num_planes != fd->num_entries)
+		return -EINVAL;
+
+	for (i = 0; i < num_planes; i++)
+		plane_fmt[i].sizeimage = fd->entry[i].length;
+
+	if (fd->entry[0].length > FIMC_MAX_JPEG_BUF_SIZE) {
+		v4l2_err(sensor->v4l2_dev, "Unsupported buffer size: %u\n",
+			 fd->entry[0].length);
+
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 /**
- * fimc_get_sensor_frame_desc - query the sensor for media bus frame parameters
+ * fimc_set_sensor_frame_desc - negotiate the media bus frame parameters
  * @sensor: pointer to the sensor subdev
- * @plane_fmt: provides plane sizes corresponding to the frame layout entries
+ * @plane_fmt: plane sizes the frame layout is derived from, updated in place
  * @num_planes: number of planes
- * @try: true to set the frame parameters, false to query only
+ *
+ * The sensor driver may adjust the descriptor to its capabilities, and it may
+ * use the plane sizes passed in to derive the layout, so @plane_fmt has to be
+ * initialised by the caller.
  *
  * This function is used by this driver only for compressed/blob data formats.
  */
-static int fimc_get_sensor_frame_desc(struct v4l2_subdev *sensor,
+static int fimc_set_sensor_frame_desc(struct v4l2_subdev *sensor,
 				      struct v4l2_plane_pix_format *plane_fmt,
-				      unsigned int num_planes, bool try)
+				      unsigned int num_planes)
 {
 	struct v4l2_mbus_frame_desc fd = { };
 	int i, ret;
@@ -862,28 +892,38 @@ static int fimc_get_sensor_frame_desc(struct v4l2_subdev *sensor,
 		fd.entry[i].length = plane_fmt[i].sizeimage;
 
 	pad = sensor->entity.num_pads - 1;
-	if (try)
-		ret = v4l2_subdev_call(sensor, pad, set_frame_desc, pad, &fd);
-	else
-		ret = v4l2_subdev_call(sensor, pad, get_frame_desc, pad, &fd);
-
+	ret = v4l2_subdev_call(sensor, pad, set_frame_desc, pad, &fd);
 	if (ret < 0)
 		return ret;
 
-	if (num_planes != fd.num_entries)
-		return -EINVAL;
-
-	for (i = 0; i < num_planes; i++)
-		plane_fmt[i].sizeimage = fd.entry[i].length;
+	return fimc_update_plane_sizes(sensor, plane_fmt, num_planes, &fd);
+}
 
-	if (fd.entry[0].length > FIMC_MAX_JPEG_BUF_SIZE) {
-		v4l2_err(sensor->v4l2_dev,  "Unsupported buffer size: %u\n",
-			 fd.entry[0].length);
+/**
+ * fimc_get_sensor_frame_desc - read back the media bus frame parameters
+ * @sensor: pointer to the sensor subdev
+ * @plane_fmt: plane sizes filled in by the sensor, output only
+ * @num_planes: number of planes
+ *
+ * Unlike fimc_set_sensor_frame_desc(), the descriptor is filled in completely
+ * by the sensor, so @plane_fmt does not have to be initialised by the caller.
+ *
+ * This function is used by this driver only for compressed/blob data formats.
+ */
+static int fimc_get_sensor_frame_desc(struct v4l2_subdev *sensor,
+				      struct v4l2_plane_pix_format *plane_fmt,
+				      unsigned int num_planes)
+{
+	struct v4l2_mbus_frame_desc fd = { };
+	int ret;
+	int pad;
 
-		return -EINVAL;
-	}
+	pad = sensor->entity.num_pads - 1;
+	ret = v4l2_subdev_call(sensor, pad, get_frame_desc, pad, &fd);
+	if (ret < 0)
+		return ret;
 
-	return 0;
+	return fimc_update_plane_sizes(sensor, plane_fmt, num_planes, &fd);
 }
 
 static int fimc_cap_g_fmt_mplane(struct file *file, void *fh,
@@ -970,8 +1010,8 @@ static int __video_try_or_set_format(struct fimc_dev *fimc,
 
 		sensor = __fimc_md_get_subdev(ve->pipe, IDX_SENSOR);
 		if (sensor)
-			fimc_get_sensor_frame_desc(sensor, pix->plane_fmt,
-						   (*out_fmt)->memplanes, try);
+			fimc_set_sensor_frame_desc(sensor, pix->plane_fmt,
+						   (*out_fmt)->memplanes);
 		else
 			ret = -EPIPE;
 
@@ -1161,8 +1201,7 @@ static int fimc_pipeline_validate(struct fimc_dev *fimc)
 			unsigned int i;
 
 			ret = fimc_get_sensor_frame_desc(sd, plane_fmt,
-							 frame->fmt->memplanes,
-							 false);
+							 frame->fmt->memplanes);
 			if (ret < 0)
 				return -EPIPE;
 
-- 
2.56.1


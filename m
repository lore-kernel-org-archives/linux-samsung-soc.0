Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017645;
	b=ATnhSGl9eFt5zlbTRas6Me0ciZq+mKpnSPSGaLj0Bv1hI+tSUxuFEKUTXtmZu5cGe0nG
	 qSuctZfLo7WBiXk5g6H07BUtaPWCtcoxPz/Yp9q5q/6T1ZQRbOizIF6CCRnC14COOefnw
	 x7ZNHofeMNQTPnd8NZFxnprPGWuOXA7mEKzKOmVGBG4+wi+bZGvdlqfsYVyqQUdxetDCC
	 /kVbaeAQJt3/UmzOCfYq9Lt5wCzv72xPr5GY/r4Hogn0c+jxvJ3Yy2bPxlsA/1Wk5QLQs
	 Iuq4gc7ya3gP7jSOo9cvVrdLAZsxubd/FMDHLCB89v0EGiEGWhWhEUog/q2sWRZ0K7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
	b=VYQP4uenPWAPQ1RR0NqTXKTxGaWOlERL/nn/o/rgVtVRZKnpoREjNW1ge0XE6v8fWd1/
	 Li0ZmwEzyg5SvHnfAS1MClpRJgopM9HJx32VC6nLvQyVHhDKlXw0syhJ42Yi1a0sDrcBA
	 JB6gZnYti+F9CJZcvfOEPxW0BQ6A/u+LJRMeMfZ85wiYmpvCcL6h/s+bMUk4Gi8Uh6snT
	 7qXqawl3h9sWaJC5kPq5Ik+hdeTlEUDrAGRLxCpT7mGvqRIP2+p1lD+gH/NMPFx68XyiA
	 q6eH5xNm5aCEoJRqGbWMK3Zgmu2LP1xMzsLOWDiq9ZbHYpC/nxwMzmJe/R2E0PSDdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBTtdHpy;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD5F606A329
	for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 05:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBTtdHpy
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9101128f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 21:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017643; x=1796622443; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
        b=XBTtdHpytVfZ/CzL2LGUUkupkGL8QCeoYWiXcH+Qns+7etBYR06YZxvmAS5ZgSHtYx
         uDUJy5hm+s/00RLlIzR6oZYkDSGjhvJXkt6LZVG+2mhS3Rn59jYS6Cl7kCPWltBv/83R
         lDuMuDYk9tmWVUmrVJOc5e7d0hXswvJKBtg2+qtEGPIaN+KH5aFPqPe+ZCyv3hiOBA1T
         /8iSavbpQH9BBTf3Fy+SDqHyshVImRzXXtKs+Dw3ptgFCDKxTqNfiMiz7AZqcxKYAuUI
         USfkbTuWBl28deqsVwJBYSOV/acjEpuF+XBqkhIW8jDA1Uw+weMzB89ifpT8qiAamdET
         t48Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017643; x=1796622443;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
        b=QQWooXOFj+6u+P32txzylDYePDXAETiNDWVsOLz0tr/ZTB5u7MuZuwEqYpQdypiylj
         2wLM9g7XReAlzx1NuLp6HC0urJcSZejClc8KBXcq98Mpf9hrnzkMNIpiK2TLtDpFYfHO
         TgFbM1kgPK1LsEZr1FxGCfitiWm9+QosQdu8GQgTPQ8UKcoAei4JunD3DL+PnzdOub4b
         LoTsOpNkiZPU/IsVjPyLtI4rfwiVmc72X/NSKKGE1PAF6KM4I4m93lhqqL2LqpmDWu9r
         M9HzzldYAe3N8Z2T+f+JoHdVV0X9YjBJpt+2gTB8Jc/APJTnRta1OleAY+k2vi8xat2x
         8Icw==
X-Forwarded-Encrypted: i=1; AL+hErHfp9nkoZwYpltwMhYK+DCCCkKQ/GKMRNRoi+SKbZ0szyQntMDkEfSti+CbV6eJJTlfvCv59k6wqAmicsbi/xW0PA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KVi8e9j9zTtSFvsBUwr3iSY0okzjLimS82kQOsDto0qaUed3b
	ORKD/aCxq3nFfoCpGAg+zimHr9x8ZntVDPfnr+OlWpxR13kSfOE6bF5j
X-Gm-Gg: AZFdTZe82HSbbOFYAVFXyi+EOOJlH/GGmDxf1GejFb2iGRWAbTbI4gxvk9Pqg7TC4bO
	Us/XE3I7s6sXlu8q8LLxVnCEkACpITcY/UakEwJoExM35SSJZEy4OvaaTvWhpifnHKvUc4Akvm5
	F5yjjmk+TrECxsxj5veP6uBGWjTNs8KqCzn4GUQOe5s6fJWBv0XQSmg8QTlNtQYee8U2mZkkp+F
	8bpijCTr5Y2qYeEU9KaEYvAmpXbhdvZoV0T0WqH/u2e0jCmA69vPUXs2k7Z1nRq7VD1GNLaElaK
	RXIanjW181hkzAsk11otVAhvMM/+U4kq9iDZx3cpd8tFqEmEfHT1ZTQF9A/9T5vwaCu5gOgl92P
	Cl/y6CYy3ZsupAukUrCX9mmIcNK0gs2O8M7ZPYGi24JufEhG+DkLeWIZG9kioglCS5t4GeMMnHF
	RrQMc+XfNmKsTDG6r5Mr6HCRXV4BI2dISOaYu59dhxe1sc9KCzhd8plyoFou7cFD3Xf/3O58u0A
	F1Oge7F4WMGpO9pfm8I5QIG7VJ4HLOQuNm/lY6vCBg5ZEQg/bNmE/fThccXJt3uwQajy66ypDkM
	OIOlhjz3Dbpi4NRRxGFiyzLLwzfH2Gs8zv2EvQm5wF5imTvi35ysR29axTmO4O2TxtyCBn5lwej
	G8Co80MjpV1iP6c26yKJCry5dpOnHaRpncvYHYAaJOkM2PGKLMgxTSflA3mZ92jSYOn0=
X-Received: by 2002:a05:6000:299c:20b0:4a7:9630:7b4c with SMTP id ffacd0b85a97d-4abb9459073mr45637905f8f.47.1796017642876;
        Sun, 29 Nov 2026 21:47:22 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm71376677f8f.14.2026.11.29.21.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:47:21 -0800 (PST)
Date: Mon, 30 Nov 2026 08:47:17 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Damon Ding <damon.ding@rock-chips.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
	Andy Yan <andyshrk@163.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v7 12/20] drm/bridge: analogix_dp: Use platform-specific
 HPD detection scheme
Message-ID: <20261127191930.YPrJQfCE-lkp@intel.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125112141.1434903-13-damon.ding@rock-chips.com>

Hi Damon,

kernel test robot noticed the following build warnings:

https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Damon-Ding/drm-bridge-Select-VIDEOMODE_HELPERS-for-DRM_OF_DISPLAY_MODE_BRIDGE/20261125-192122
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261125112141.1434903-13-damon.ding%40rock-chips.com
patch subject: [PATCH v7 12/20] drm/bridge: analogix_dp: Use platform-specific HPD detection scheme
config: riscv-randconfig-2200-20261127 (https://download.01.org/0day-ci/archive/20261127/20261127191930.YPrJQfCE-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c:163 analogix_dp_reset() error: we previously assumed 'dp->plat_data' could be null (see line 136)

vim +163 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c

3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  129  void analogix_dp_reset(struct analogix_dp_device *dp)
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  130  {
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  131  	u32 reg;
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  132  
3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  133  	analogix_dp_stop_video(dp);
3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  134  	analogix_dp_enable_video_mute(dp, 0);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  135  
709445fb6fc57aa drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-06-01 @136  	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
                                                                                                            ^^^^^^^^^^^^^
Can this really be NULL?

4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  137  		reg = RK_VID_CAP_FUNC_EN_N | RK_VID_FIFO_FUNC_EN_N |
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  138  			SW_FUNC_EN_N;
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  139  	else
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  140  		reg = MASTER_VID_FUNC_EN_N | SLAVE_VID_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  141  			AUD_FIFO_FUNC_EN_N | AUD_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  142  			HDCP_FUNC_EN_N | SW_FUNC_EN_N;
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  143  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  144  	writel(reg, dp->reg_base + ANALOGIX_DP_FUNC_EN_1);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  145  
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  146  	reg = SSC_FUNC_EN_N | AUX_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  147  		SERDES_FIFO_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  148  		LS_CLK_DOMAIN_FUNC_EN_N;
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  149  	writel(reg, dp->reg_base + ANALOGIX_DP_FUNC_EN_2);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  150  
a2c81bc12c81189 drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-07-18  151  	usleep_range(20, 30);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  152  
bf63a72ea005d5e drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-08-28  153  	analogix_dp_lane_mapping(dp);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  154  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  155  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_1);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  156  	writel(0x40, dp->reg_base + ANALOGIX_DP_SYS_CTL_2);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  157  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_3);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  158  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_4);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  159  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  160  	writel(0x0, dp->reg_base + ANALOGIX_DP_PKT_SEND_CTL);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  161  	writel(0x0, dp->reg_base + ANALOGIX_DP_HDCP_CTL);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  162  
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25 @163  	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
                                                                                                                                    ^^^^^^^^^^^^^^^^^^^^^^^
Because if so we are screwed.

b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  164  		writel(0x80, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  165  		writel(0xbb, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  166  	} else {
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  167  		writel(0x5e, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  168  		writel(0x1a, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  169  	}
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  170  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


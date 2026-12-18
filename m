Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588709;
	b=wwGVuzdKMtBQdScXRERkbexdtE1O74c4UlOlN2n5WoMg48x9Oc+pc0iJB5sCd27CqIOZ
	 LZafijaGM1LH10Ep+7TIkxpktD3DC6CZAJP8wFRE1lfYEvAwWvWntW6gOorMWR/d/1BVE
	 jmB5G5jt7gZxtjc1YxquSkIBJuPZK2wgYV0Zto77Zs/8AZvO8FTTFa6gsM0SmVpro9+IY
	 /4GAxUVx7bJXJFw+LY0vUwJm8kiBU154dkQl2NfXAIlQc/RCW7rLyBlBZLU1QBywqWE//
	 Q4V4MVfy27mLDY3re6J/uZEaYS1tZNRNoRwI1fKXxAMmtMYivGqYQ+TZT8Z1BDBX99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
	b=atm4iLeh/5ZATMQsFX48Gvhnd0ndMPti2/g1JeXJcnswc7e5Mzi5c+etxMItYjVprJUi
	 j6k0mSEBPZoFw/L4K+UBNcIG/PEa2hy3tCWVBXXtH7RtTKlDyxHeiqncE/eGpvRi144h+
	 QzyiPiadvFn+cu52+91onJeGoIcR9K49gGfPxeOJWcZVYnZiz/Px/naxC1jFxBIPVD60j
	 jOf53CZeZ2QYFVEyR4mMGGgzfl6mqAhBfDU7iskCfcWWU47MBG/1YjcXk7MTZs+4WAIh7
	 UqOvWIIx/kuybKf9Jrz1I6TixrwF/LA31oN6vhOdHZ6TzIFWpp8wm9qo6ddED0XMH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LkB+cViK;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB162606A686
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 10:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB162606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LkB+cViK
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1978584a12.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 02:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588707; x=1798193507; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=LkB+cViKflNmXy3dHVCoWYIKN00bbPO+HlhgPnGrg2h6nnTBqi9q2O04HoeabQc1pO
         dS4g1sMubUacBNVzCbOkWVJ8uFjfi7BXhkzccft1iOEsG0o7l5OdoNhF2IhCjHcjDSYX
         C6A8sPd9ObQmDykLhtJZJKjVRuo1RfTmiPgGeCnhq9wb8t9pxYBH6A3Md+URUE940j4z
         YdleflDghWw72uf2nNN4dOpNod11slsCUEApOm72C1vKTVeWnUMuuJh9Z1lHA36KlbEf
         lPYEzjAl5GQP/wdmydDLfFrwPokf3jVCzjVflqvQ8ZOEZxCS0jcr0jGaPOjImAPCVcWt
         hukw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588707; x=1798193507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=h2DHvqf0aBu8wH4Sf4JoxMH2ypd64nDnG055ppKRSz/EMKTj1cD6tYki9Jb/KYatIm
         HZwB6WPVKRs+hYqN2uwnSehsH5RpeYnJ7tnrG5SJfVSBbSss8UTXRqKNBPIotisGQWRr
         CgwZnks/5kxZ1gE5fF/mO2R83oPxPpQ5LSHi2B77IJUfKRf5Gqkh8ZB3eJZNsctc1b/x
         sfztqp2RUmEs2QJbVTEniUBDIR7lZXroTswgNJM8KbqwJ5zzII+yF32+aTMbfGu9hszc
         apv95im8G6TBdRBMytn12JFlYS9kssYrq1qRlHAuhTn1Lu0oV6i/rXM/5kNDS/rTlz6U
         zRsg==
X-Forwarded-Encrypted: i=1; AL+hErGQiex+MoinNkNFYL+q4X2b1pH+G+/tyYLEh9tdtvshMOtm3YLOh5HmX2UH8nRbWap2ql/P5CPx3UUdMDvQAFx4sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJi+x7Uxx6PoKvJ7Wctx46mI/wTN9q3HnRzqwoSb6rW9ZNM1wB
	6HBgcXpv+fVBaJORsNQMMPM906hMXiHjV/8insoJ84KYh5WiXBuZ2aXdY3UMNq3Ll7Q=
X-Gm-Gg: AZFdTZfKPVlUGYJE0KWWwAYLGT54BWtn5FLuApurajt225sk6jZGKo05Uocw73vF0Xd
	pq3CEtuxIhQfVz8VPqany05/nrSB/Eopph9MtFp0RJEyEKaMl2R8DBT1irsz+50Q4g1o6fHa9Ix
	EqMVHa6AdWcyp/kGmjxIqxzwoQo/ziBaLLDROGLEpom1DpjToVlBxcDPjKD7hOnh+A6lezH4yWZ
	6S330n2Aqv1AA7c7zn23S59ELJnC9XBjtecvMFE/pOAxgfGLjH3IhJ6nR121Kj3oQFfOmFrRuud
	Dt5pOC/nl+Pcg3JbLzqK6wIeUcgIb8J37gGR38Dg29f/eHK5wF0UBwwwJ59zpSuP9H0iPgGhmtG
	2XS3KSB/rPryrgsq1PeFgiZsiNoAU1wkstwlke10ARQFYpxPLJ8fqnIXJBATETCIy4dHdbYigYX
	otcl9ytuIfRl6SYex2sCxMYI6jmV+c7VxWCZ7ncshEI98BGKSaQOP4jW2+PPIwbiQY3GoLrXEnY
	IM2s0xHh4M2PCbh/zH3HE1AB5mrCNTZmhtpGD6t7al2WS0OHq0WY3eIwUV3zvXx/BKOEP38348S
	pTEKr4xJALhuk4nIjg48QfrWTPtbMahNaN+iHQiGtWZ3oFmqN6DYrf+a48jF6/zrOP+1JyQLGeh
	O8SEO5Tf95i6k9RAcDegCU/lwyCjCLaOJp0nyfMo=
X-Received: by 2002:a05:6402:c542:b0:6ba:6ec7:abed with SMTP id 4fb4d7f45d1cf-6cb35483337mr1909889a12.27.1797588707057;
        Fri, 18 Dec 2026 02:11:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:46 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:11:38 +0000
Subject: [PATCH RESEND v2 1/3] phy: samsung: gs101-ufs: terminate
 pre_pwr_hs config
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-ufs-phy-oob-v2-1-446067929919@linaro.org>
References: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
In-Reply-To: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Booting a gs101 platform with KASAN triggers a global-out-of-bounds
read during UFS PHY calibration:

    BUG: KASAN: global-out-of-bounds in
     samsung_ufs_phy_calibrate+0x144/0x530
    Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
    Call trace:
     kasan_report+0xb0/0x108
     __asan_load1+0x98/0xa0
     samsung_ufs_phy_calibrate+0x144/0x530
     phy_calibrate+0x70/0xc0
     exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
     exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
     ufshcd_change_power_mode+0x58/0xd0
     ufshcd_config_pwr_mode+0xf4/0x1f0
     ufshcd_post_device_init+0x2fc/0x4c8
     ufshcd_init+0x12bc/0x18a0
     ufshcd_pltfrm_init+0x200/0x3d0
     exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
    The buggy address belongs to the variable:
     tensor_gs101_pre_pwr_hs_config+0x2d/0x40

samsung_ufs_phy_calibrate() iterates through each configuration table
with for_each_phy_cfg(), stopping only when cfg->id is 0.
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
so the loop reads past the end of the two-element array into adjacent
memory (offset 0x2d is cfg[2].id).

Add the missing END_UFS_PHY_CFG terminator to
tensor_gs101_pre_pwr_hs_config[].

Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS phy tuning")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-gs101-ufs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/phy-gs101-ufs.c
index a15e1f453f7f..d4af94f3fed4 100644
--- a/drivers/phy/samsung/phy-gs101-ufs.c
+++ b/drivers/phy/samsung/phy-gs101-ufs.c
@@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_init_cfg[] = {
 static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[] = {
 	PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
+	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */

-- 
2.98.0.rc1.299.g237ac43ce3-goog


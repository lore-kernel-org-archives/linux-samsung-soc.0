Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471111;
	b=4b5XvsT8HTEIgjeLHV+KZ8sbA6V+jensYX+Btet9Of3jltaQC444pWE6V4INuuLp1sAH
	 UQyr8M6db+GP2noTpapd2KY/ajN4WTAnRPKh9pE6jHVKPlIVpBo1TDWiWo0VfQLjAtWrG
	 uBI0ERLKDVRiI79hrJEQjsk/1B4B00FwYZXr8o3d/aOaVkpgdVPJCZPAVLlxHwRppHtFB
	 /GsDxgPadm5miVIevHYRXKZm9N6puhYfSIggYCOQRtgVSQ+b0prVIsH0P0OT0hpKCXtyQ
	 uAHbecQ5Jka6r38KK641Tjfnxk1fT+AyBxdfrjSqr9+DvHWWSFnbhqpG9/xPmdiYOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
	b=IvoZuZWcMVIcMziqHREROiq3D3R4kD85q6s5eOQEjOC/1+u0D3II9HRmGBL8DNtsCvVW
	 HTjapkH0+v1JDG1ZCBQA+ag0tGj764zSi4l94cPe5EPsqbAtvaECG2CNcULbzk8Q/9NEz
	 yuhsegCRLFIOGD7KwoUMihJVnE8C80/YZJXKqiwa6L+UZ6+/7iHWCzvPE5byNbep9gzrk
	 U+kODv1XAB9qqMFsEA1TJbCZ4xD5Dzoemzsg36/iLF3CrOuTjkt0xURawsQi90IysILi3
	 7cDqdXvRKHz0BFj2Vge5W7qilc3FH+vM2qOkIkDy31IagIb/bE5MMrbLQpSpDVC2cWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7+W7vkV;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814BE606A321
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 01:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814BE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7+W7vkV
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so1632345e9.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 17:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471109; x=1798075909; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=C7+W7vkVas52KGD+y6StIawbal4O3xW43g7wZyBqFFL+2hV+Dac1s5zsVa28wcv0FS
         HRSJBA72R4FK4bHhwN/jsOd19G8BuPxaDBlll3oEGd9c0j3ey7rW4FEyFxz3IEhSfFpv
         6iuuoSo0gd6/JnXWEBNW4l75bkIzHv8HMJXG7Hq4kyjvsswN3D0U0UXe0Y0hlN2nQMhe
         E0xmqXQRygzrf19Tk9NE//SCLMeu8E/+4wNTeMZOmKP4IVfbNpuYcVJodg1OpVbEijQh
         BXWsq3eUphjpPhqYOIZ9UyRaDPlN0DI6O7mVXA0Af7YtdnmJKKrPM2kkBkpdG03XT7u+
         YE5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471109; x=1798075909;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=HMQv0oaz71kZRwA+mjeKJu994UK3zqH0LaH77IUT+Kk1enkL41F7/YlvJJpHovIlpD
         HtVJCrAxSsMlfUK+7dAOZ3NlFFuMj5OzKbO9guucXxZ7ZXtbNBWqIbrk1gxWvo4wtyTd
         78UW5CGo/gjqafIPXUvGeVEU45bF/wiU82QocJOKKlhNbqUob96G9PxUOH2yhrieaD5l
         lvzBPbUzayqjKtnj8L00x1KkqLA7/HTlLdUPl6RRfkcoMW9QWiwDfgRXnVz8YumoE8Zx
         jRKqR+0n+4nhOQmF7KRo+xHPtn5Bhxpd7wNctQTPjn/oXLiDEygY8JojXZ9lAaKH0JhL
         lqlQ==
X-Forwarded-Encrypted: i=1; AL+hErFeGQwx4+/m+6aY3qIzTQLo7XOn0wGgPYXiVSYLW3xlMYfg46+d4qv7hWquvdF2f1JY0JvHQRlvooyzQO5tR5LMeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxUtyzUlUWdvjaBkihx587xINjjOUK2NNlFeVjkKTOPjWzdpLf
	gqO9NJedv26fVzLHnqPRKSa8Njw5FViBfe/XFnUOcZ+qX6GpCace9Cg8
X-Gm-Gg: AZFdTZccM5psTJ+5W+AqoB0EgRVbD6RJ3XeivNtV5kqa01gB/mLadw0jfcOcIL9FGGo
	2OWt4AzVq5/Xlf5JAaknsAATMhKMiCK3gZQLRrSRk8W4mshElGMx5giU/1mzI00Gzq3o7rCGNS7
	9QaSOdoQqpFMvmL3/TFycxc/l2g4ZNz//QBLMcRZSZ1HDs3LFK4HIkQ0qoVvHMSYMMyWw6X3fNj
	kgFAjghKZDXm8PbDp/nILIkcE83+57iyYWIDVe9XpuY+YEp4eh3JuZoI2JHngbsS4WF4JONwkha
	gMqFvV0dRc0u/4kI2+gW1cj/daD3F6U9tmO9Ov3Z9RM5UnQgnd/wDyrtfttJg2eyj8ZcbOFFNtd
	Kn7YnxqTU/1LmM45ifB81rtmDOhNXsOcC/moy9qic8IlEVneM/hr632ypxSyZkHwo/1YA3T5IJo
	fdO/pD3oo5X1j+ICw58sLmfEgQvSmCi8cTQLSkKjhOYRCrNwS+NB/kY6Lu3Ff7ermi3Z06sHDOX
	/rmBYbt/+kS1Lod04tT4+LKudwhlqQzJcln7m5HPVi4IP/YcNTgg6qGv94O+CFEFgHb5LSKIZLd
	SXU2yOQcxYAcoYpXc0x3IwPysF6IvhB+7HDabZ7QEm6N0ZTxEOGhC1edTTjLS1PDQLhqKKy7e6O
	+d5tBEgFJughRCOjS0vH00X8RLbE0SwIT8jHwdoV13SGo0B8n+w==
X-Received: by 2002:a05:600c:6308:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bd9e0df38dmr4416655e9.31.1797471108750;
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Subject: [PATCH v4 0/2] Add USB PHY support to Exynos7885
Date: Thu, 17 Dec 2026 02:30:31 +0100
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDsQ05+EXqWIGJ3UKSWVjCkp4
 t0bdfm9xVtAKDIJ3KsFIn1Z+BMKLqcK+rELT0IeikErfat1bfDNIWWcxh8GyjMaa69tEtdu5ez
 8YDujPCmCcpgiec77/dEcluRe1M/bEtb1D++HH6h/AAAA
X-Change-ID: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

This set of patches adds support for the USB PHY on the Exynos7885 SoC.

It was split from a set consisting of DWC3, PHY, and DT patches to
support USB on the Exynos7885 SoC [1].

The Exynos7885 has a DWC3 compatible USB controller and an Exynos USB
PHY that theoretically supports USB3 SuperSpeed, but is not implemented
in any known device. The vendor kernel also stubs out USB3 functions, so
we do not support it.

Changelog is filtered to the changes relevant to the split out changes.

Changes in v2:
- Use unsigned long for set_ref_clk_rate
- (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
  error.

Changes in v3:
- Add Tested-by and Acked-by tags to phy driver support patch.

Changes in v4:
- Split out PHY changes to separate patchset
- Rebase on, and fix compatibility with current linux-phy next tree,
  and fix typo in commit message as suggested by Paul Menzel
- Add Tested-by tag

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

---
David Virag (2):
      dt-bindings: phy: samsung,usb3-drd-phy: Add Exynos7885 support
      phy: exynos5-usbdrd: support Exynos7885 USB PHY

 .../bindings/phy/samsung,usb3-drd-phy.yaml         |  2 ++
 drivers/phy/samsung/phy-exynos5-usbdrd.c           | 27 ++++++++++++++++++++++
 include/linux/soc/samsung/exynos-regs-pmu.h        |  3 +++
 3 files changed, 32 insertions(+)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e

Best regards,
--  
David Virag <virag.david003@gmail.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099647;
	b=o11vJyCp7E7OmHMvUmQHzwiGNjIY+r8YlhW92ZMSj+xEW/y/D+/O8gW1B3OX9lkybZW1
	 rGTUzFxSr9XZ+LIwlA2/GpLx4eSZAY65fbsHTQIeOphfwEhNur52xnt0iT507irOmiyup
	 YsmYrZ2kxjHxxGwfPjYyTOICf0CTrfIrmeOiQycZJaSHn1v0xrflaZ7cI/SYl6smQIFuZ
	 XkCKUG+SXblVZkZjI4Im7+PMkZdHjaaH5oDK6pZPK3E7LaSf5GPHOBK7lWB2+wx5msgUr
	 cNgkg/8UTgXxJbJii0rP269dvib2vyd8znb64Sna/aDoaKej/BADNJxbNuE2e4F5jww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U+7F0NLy15xDmvpVHs5UBA2SbGYS2rL4iDwsgmfj6oI=;
	b=Gr3bzkR3Wx4WlfU1QgdRCF3NTHLko+zjm6i9yiGMALT/HxBIINZp6N3KNOGyYlf3L94a
	 lVZffINkRwYpAfGlXLP/1RUnRKcXCgHqVcrUp5WSQrib0h3myuBLpYbzt/2JJiSNBKrZX
	 BTBrcELdyFPLp75+oL0q9rtVaAEFFvg2lBGqwYKIU3fr4oNUtYd7sx7mtVnkzlUOPz9gl
	 eq0JHZ05dgkPQHB9eCBJ9obbij2cdnQrkZboHXCSTikCwl+m94UVJWFqnY5ZjmohWnB76
	 dOzpAgv8jCc0fBLhcIAeJtAzRwm3OoiZYIqxTAWHNwF1uq56GVXqVNMeu8CuhCpyTTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iblnHY6Z;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD328606A325
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 04:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD328606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iblnHY6Z
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04e3bf46dso84588575ad.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 20:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099646; x=1796704446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+7F0NLy15xDmvpVHs5UBA2SbGYS2rL4iDwsgmfj6oI=;
        b=iblnHY6ZkZZecezBwAwG8Ey5J/OAAFZXdmVVwEQxBeRufUtkC7Lcl3tTwE8PyPmtQp
         LtVAagyG/LB8jOIcUGtw4JhrHzkkiOHQDQLsGP6F/xnOYBM/sYaLMPsn7oYWzbN51O3i
         Uww3iXxF9WSxN3Vd/iawFIFaV88yPH/PJEwoT/s3TD5TobxvKeSbrO2RtvUmjiEMzsXy
         tXO9JDBrMK8qShEkfaPVaaSZYDHIL0OuLxBMGt2Jt2euwVcq4HCZtXIDzFdNl4E2YDIB
         lBoW8wg1mHgeYGG4Hyt9NP5qC75GIfnmm4JzKaEiyttsZSsr2d+yHVjGoAAYh8tVi/br
         QYqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099646; x=1796704446;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+7F0NLy15xDmvpVHs5UBA2SbGYS2rL4iDwsgmfj6oI=;
        b=TcA7nxUSq3zktjBJSisqdj6Zfr1ZallLdsySOT4U9C+PCg+CJEgyb3XbRzdmKOOOik
         lt27lOOKn3WtzTuUIx3eOudcmXeGfK2V1j+fZsIO4qgIN+HmSTrqKYjx9BZjuYML/6bO
         DWaOfgP3SGgtLGGzTaSruJ95TLKxTFEEk14U2wOJ5x0Pqx9nbBpquYsqVh9UbBlvFARM
         +TI+7BnwAiOEvhAq6+IElwf1IM2FjAtI2/kFcbloVbvGwaQPvqJiwo3ozuc07xfbA/FP
         ZvGYXqRJeFZxdj2vdEcX77LEcc51vqtUaXuWsvIvfTA5+TUuy963ll7EUGpa3PzrAaAG
         jINQ==
X-Forwarded-Encrypted: i=1; AL+hErGcJ6yDOoD2u5Jo6mO2m2quuz2ZesKqrMG+pnK7DtDWGaRg7UNQVU5EhmR90mMKt4mymPw8IMdmZurfqVpbFdljMQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8T+u9oHvEy72dHJnKI8frw5wWexmZfhgp5Yhj/uXj1mbynsJqf
	+aMD3B5kmfiuHQZQq3ARHUCX0QVhojBfApGmlkFfwrki2ovGovncHotz
X-Gm-Gg: AZFdTZdTuAjrTh4VPdRjLOm/7aXF6zSkbiUXZTaPGPZXJu/d8TD/8UWDycQwIydS7FS
	wgPDfGOrBfqaXKHqKBLiHoG1Y4z7y+v9l0KcjEqihGUoUlrhoqyOvce7K1Uc26Br6n9ftPPBkEv
	kKqPP7t/Q19RjAwsVTQbPOpowDCAToIxjVoHNv+dhi7H623lLSev9EUQvb3HPqyyjJRVMpJtUu7
	Npbib6omxHTjlcAbCcboSI4RgxpvpJF/eqgm/bjBhs8uA+clMUmboFuiHnozPG13vlF88gmLsPx
	14l68C90WInT7Vw8s6/ndLwAixmygCUvYldaWK2qSqbTV7OjEq4OuV1Oz3xpAqWE0rFe8ZQL9E4
	WRmdMDEkCMw1ZLTDyjiLejLg8l6CMBmXbI0DeGiwKwwm9E2KBVc0lSUc75DSWjNx17iNQpqUqgI
	/yYEcO0FysiHv8qM0uO8ms6tJlvLSRnRLHiWRmPxvjibuv60O2djNzwYEv/qJbeSWbiN9Um1C6l
	mQ/jWQ9hRCXCfqb9OiKccf5F5hbjLGia1dxUto9Wy+Kv5BMcR71mtWzuG7YmIhg7ukNTERLkym0
	pUOpongsxCZbvxFwjTenNUcgwcv73y897vaUvSuaawdEVuunK6OfirMkMXki6KdkQMcbX9smVQo
	54IBlfPNTlWw/EDS1Z4pb20JaZ3SnST5Ru5p10slOMA==
X-Received: by 2002:a17:903:1ce:b0:2dd:ad74:ac1d with SMTP id d9443c01a7336-2f03f1ea44bmr381944325ad.24.1796099646230;
        Mon, 30 Nov 2026 20:34:06 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw. [180.177.145.62])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm180000515ad.1.2026.11.30.20.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:34:05 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	dianders@chromium.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	hoegeun.kwon@samsung.com,
	human.hwang@samsung.com,
	dh09.lee@samsung.com,
	treding@nvidia.com,
	andrzej.hajda@intel.com,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 0/2] drm/panel: samsung-s6e3ha2: Convert to mipi_dsi_*_multi()
Date: Tue,  1 Dec 2026 12:33:55 +0800
Message-ID: <20261201043357.2064027-1-hungen3108@gmail.com>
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

This series converts the Samsung S6E3HA2 MIPI-DSI panel driver to the
mipi_dsi_*_multi() helpers and fixes an error-handling bug in
s6e3ha2_disable() beforehand:

- Patch 1 fixes s6e3ha2_disable() so that DCS command failures are logged
  and ignored rather than returning early and leaving panel->enabled set.
- Patch 2 converts the driver to mipi_dsi_*_multi(), removing the custom
  hidden-return macros and deprecated MIPI DSI helpers. Patch 2 is
  intended to be a functional no-op apart from error logging; see the
  patch notes for how the command sequences were verified.

Note: While converting s6e3ha2_enable(), I noticed that it calls
s6e3ha2_test_key_on_f0(), then calls the brightness update sequence
which ends with s6e3ha2_test_key_off_f0(). As a result, the subsequent
commands (s6e3ha2_aor_control() through s6e3ha2_test()) are sent after
the F0 test key has been locked, followed by a second
s6e3ha2_test_key_off_f0() call. I intentionally left this command
sequence unchanged to avoid altering existing hardware behavior without
access to the panel. Please let me know if this should be handled
differently.

Compile-tested on arm64 with W=1, building each patch individually; not
tested on hardware.

Hsieh Hung-En (2):
  drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
  drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions

 drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 286 ++++++++----------
 1 file changed, 124 insertions(+), 162 deletions(-)


base-commit: 5de4885dae61a0e1708402e1fbf8f9d600ef1f4f
-- 
2.43.0


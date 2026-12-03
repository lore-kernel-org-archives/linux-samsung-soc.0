Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326610;
	b=QvQMHg4j/Aw2+5xYQhRtNrVoKJD+Aw1hUkSSTPm1GPRIWKaYsjZeuMPiA2Semc6kxMWr
	 2/Q2+sq57phsAr9Pitd5xKNtTf+fMM+9mMgMa+IH1yLR4R29YpLAijK30q5RcOuB6p5Jf
	 Am2YDDY7HcrrYfkPE1QvBaSspLdTOIA8+3I0J6O0lEzbyA81NqbhXEN+aqCoGF9ZAc592
	 sl2TmgVEiLUzYeEgwGb2JC2HgtEYeoIzbzbYHcKJzwhsqFUXokxh0wHnEvEroPGhtGoZw
	 NhJJUdGXl2ria7XtJlYacR8QTSh3YSJf+HpKZTrxnuWyyTVsX6ZLOqjnlr8umfDls5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=iBzdhs5sGTZSSmKHYMzXtqc9Wce7hq9m+xqnG7rk7tY=;
	b=voWE33L4+9MDDNKzsYc4kdfbDyQkWQuvzwit9AaUT9hRJ4P83AeIZI3nGvqk2Sk4KVkJ
	 bM+bh1X3WCg3oes50cLXRHTcyMd5Ryvx45vPdcqYwlUvX3XKfqfZEiQrOuL1kIB6F5s5o
	 HckmSPmTtOhwjmpbA8B08x8TKMRmD23x4fhxf8BjvRqAlsFXDBscXlphmF2gd8ab6yOrf
	 9QL02it+SJl31/GecXdsk3+K7fBSsxOuqXTEHFnwxzdmdg/GYyzFKg9KZsg9hgEMHgtRH
	 L+2qbnWO5Gz43B4Kh+GOg9/UE6tkoPex5chz7edpUonv+wrPFiYMATLrDA2+EPbF8Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WbW2CdPW;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E044F606A6B5
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 19:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E044F606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WbW2CdPW
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so739085e9.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 03 Dec 2026 11:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326608; x=1796931408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBzdhs5sGTZSSmKHYMzXtqc9Wce7hq9m+xqnG7rk7tY=;
        b=WbW2CdPWpyMxQ8fCl5UBauQuwMCOF0oXHdRSuEWEkkobdKf0LQgK5f/IGxPiAUPTl7
         C7djk1eLYnPZN3IyuwgWV7ZDa51v8z00XH9rJsTMm2t2NHLrE5djzTZGo15r6PPgyULr
         /Sy/rDYdTd7StPCqgN5i6hrnR/R0aB7MIFYR3NdaWrxIotHF3FSa5+IEyoqtukfg+osT
         hOXJsQFA9E7RIxY7fZ/MnzTFXs3e0EiRsvLovFqtpfAbnSHhP7Kv5aC/Gg+ES8s+exaM
         jNX5Z54cPHqJDqRcxvayv4+hNx9KfoBkHr7Hdgrg88zV+AulqGK1JBBQEU0rJc6m7oGS
         b/Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326608; x=1796931408;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBzdhs5sGTZSSmKHYMzXtqc9Wce7hq9m+xqnG7rk7tY=;
        b=EArIw3lkUDHTXVXwC0X1BlmWsGtfB5+/ZMiK2tVaI3LzpjEBLB+FiJKeYufkby3Q5I
         f8aWwxRYoUMlzNVXssVTWXeSOG7xq7fyZxEFTIV3nSvBqsOhkc1cQDNOvGKsq1vd8i3U
         DdnH9w1+n8pIUWy+G0k/wSIt24WxB74+dSGcEwBW51xv0eaX1D0D/T6xHojlllk/iSr6
         ZLdr3C9IOiGHVigkA7SwNROebnGAineI/5dOjJhl+/ZggHbkY31yxMUjIKRX+lhsXKL+
         7eT2PV/PqwMlvHhZ8JR8iLWvGhABN8M+kp7XMKf6aGh2qAhEtSXlxGddgIe4TAq0fPwi
         DARw==
X-Forwarded-Encrypted: i=1; AL+hErGallrZcGLMtA3ZKYev7sbf5s7ihCZY7GrM4WrQ5QQzzQC0Rcew1+E4e8bIot+SnvM12WAxJuLX71oWaJZau3sVjQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z806UJ9nt3/g15jBm6vhyFppixvJ/AeBgvFEaeaCwbXQu6ZxQjW
	D9K5Qc5Jh/fPA544kSLc3EQq8/VJPq1uJU/ZcrvxR15zl2UiLGM/Cnpt3qPLPOc4OZQ=
X-Gm-Gg: AZFdTZd0LgCb/q7JsH2WiRWZtXNJt9nELmhJFM0uIzVqF/9i6nWVHG8Aq7U0bg0Qcx7
	y261wFKN1tANmpn0qfyjALxdwqAMRCjKT86VCXHDoT8LKdQ9CEFF+z1r3ScrlGc/U6v7flnEZ1o
	c1hSjdHVYLR9la1bVJj8bztNCSU77Oa1squ2qSSq6sgNjTU4XQkLTUOO+TInc2tSyNa1QMKx170
	6x63P6Si9OPk8DIFDFQgT8KuN+t8ytBdx3j5dvWVacE4X8zDa5ykf5VRM3D1pGppLo698Ppor1D
	6jtCoLcLjgQ7BeOfndPt48AdVfSaTcOrgG2wxwBCekhmCXt5rzdBzVJ5SnhAtkd4VlN036d0Et2
	iMRd5tJ8Tj6BI0vIlWzU1dInfrU8VgQs2VRGRRawbzg/qRqSkFLBqXhV8KEXTXqy5/7mDMi2WFQ
	HrgwKGxp6rqpxwpZWhnfGtoUm5LLEmcyPgKymfstN5eFvhKE5hAEo2ysZG3wekUvQDsz93Htegm
	YcImcSsZaPrYO46CmZTw8Fqv1fowIePxNXCUmkt2KJ715uFyBf3RhKC/xEpZoI6IhZUi8diuRzZ
	ZbaJLrhoPgtPhJwxbYEjl68EKHdAKrUQFyODKtix6Kq6F67cXQ==
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr906558735e9.7.1796326608236;
        Thu, 03 Dec 2026 11:36:48 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: jesszhan0024@gmail.com, dianders@chromium.org, 
 Hsieh Hung-En <hungen3108@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 hoegeun.kwon@samsung.com, human.hwang@samsung.com, dh09.lee@samsung.com, 
 treding@nvidia.com, andrzej.hajda@intel.com, 
 dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201043357.2064027-1-hungen3108@gmail.com>
References: <20261201043357.2064027-1-hungen3108@gmail.com>
Subject: Re: [PATCH 0/2] drm/panel: samsung-s6e3ha2: Convert to
 mipi_dsi_*_multi()
Message-Id: <179632660754.1541542.14872427041065876162.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:47 +0100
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
X-Mailer: b4 0.15.2

Hi,

On Tue, 01 Dec 2026 12:33:55 +0800, Hsieh Hung-En wrote:
> This series converts the Samsung S6E3HA2 MIPI-DSI panel driver to the
> mipi_dsi_*_multi() helpers and fixes an error-handling bug in
> s6e3ha2_disable() beforehand:
> 
> - Patch 1 fixes s6e3ha2_disable() so that DCS command failures are logged
>   and ignored rather than returning early and leaving panel->enabled set.
> - Patch 2 converts the driver to mipi_dsi_*_multi(), removing the custom
>   hidden-return macros and deprecated MIPI DSI helpers. Patch 2 is
>   intended to be a functional no-op apart from error logging; see the
>   patch notes for how the command sequences were verified.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/1930cb5fcf6ae1de638e7132e6f61f69cc7c7ffd
[2/2] drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8eac55ec6eb82134bec6231d255d31b787b69c99

-- 
Neil


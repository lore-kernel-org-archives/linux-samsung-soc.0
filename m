Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797057573;
	b=WPFZBLFwEqCjM4HSeSkjy3Frf4+FYch8s0BTj4DtQE+JtNJmiLvFtftKsUvV3ynlRH4h
	 k4fjAPTpJ4s1R8JjeMQNCG7EHgeup5Y6TKoibznvJ9NQig3DWvDJMb6r2HGQsbijLPyu5
	 BZ2OehdLRaGJToMx1B8Tv0qSHBRFctHkPQDcb+JZGvNAi2Wyu0CxUs4r+yCM5gbHsqxTi
	 RZeXHiIUkzElIcY/GqEyAjCJ8oJr66dr+8rUW+r+lDdVJ+QYeeygi6E0mixE4JF3L1xyN
	 ZN0KjZlDmCQujozk7sDoBDNJzPVfJ84ZBKS8+lYGmuOzTBQjUS4UQrufh1AcWA0oOfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1rC5tIthecBYk7UVJSO+fVYSlx6BVt+E8hYnbiiRi/Q=;
	b=wyDtWEuYSTSKi5JxTrGyIRr9CfVKVVKL33sqt10/n9I503+6lr0YcWQkDbi1l40MJ4oL
	 7W7zuUacPTuNgaksWtwi+mt+CLYj1hyYyyiE8NGVeSLNgVSXqDPSJvwMBw5BIx5Frsbs5
	 KuT8XShoMhybTHDPDaOozk3omhvK7ARXaYC2xDjzdrNiPU6ECUEfvhmf969wmV9ZXi85+
	 d8d7p92yEyUKCoDoj2JV8D7b8abVFTcDO5HCt1h3rv3+GhKUzxfX5ST+oKTDqMyKav9wm
	 1v4uNwJaOHUhaA0nZIAS9CloLRHHAcKKNrCGnNK7qYZXbqcYB4f/yopbHXFko8JgRJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlfBjMyw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CFA606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 06:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlfBjMyw
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559e9bf774so246996966b.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 22:39:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797057571; cv=none;
        d=google.com; s=arc-20260327;
        b=Y3sceKRH4FoWo5dhrQ/ofli7ExEuiYETckW8Z8G2cgVVrQtPDyzCSzMGcxCdr85x7f
         anyBaHg1GlUoDMq3BQmj2wR7doq1jKa85SHu0jJYSF0KGgE/6izMXjnBl+I817HRXPZV
         jQBeCzsHG9W4xAiT85EPUHm/Hi1qUo1ZHHBZEI8gwSN9OLCSTJZxjWCUwFeGPi+2kAh1
         NrK5TkA8uTGuOkn8vRrycy2aPc1wlDpIHvUQC+Et635w+JhOLL50oHKbrfkAknkR8T/j
         BG9E5U4KbtEvBgXI6EPZ6xMzvEXlAc/PnKFAMjxEFA+o2m4corIFjVb1+h/p0VH6zmKQ
         JEmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1rC5tIthecBYk7UVJSO+fVYSlx6BVt+E8hYnbiiRi/Q=;
        fh=Cv3PZ7eOr78UviuXexIpUJc1pVDxe76xMfSGjXDYBjg=;
        b=a9yboLZftsanYC6VCDAP3rsSF3wh6bbwGeScNlvo0ZjkjuhQErFzJ48vMw3yjU0LOq
         u8G82MKrzlPMG037xZyjfKqD8tOFAmkCgbBeptDYJt0QWeSaVF3OcPoXAt3LeUY/TnVt
         BqGOvAWOqivppltXFB/PrNIVYfIlYeTSAGj0qlt2khQowH0EZDjbVDcdaHSg8FY9mPls
         +iqah9iiKEIg5T6CDXPGwuG2Nae4fZ6/sj2n4xTraxr4ejNjhEEulPEbWFcrGqZ9XDSK
         u7Xn7KQqRmmp6ZW/GIXyeBJ0sZYEUfzyKAiB+KLaODR9t20LlYVEh+l5URCQ0GLjkpWO
         cGow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797057571; x=1797662371; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1rC5tIthecBYk7UVJSO+fVYSlx6BVt+E8hYnbiiRi/Q=;
        b=QlfBjMywsPzqc69nzXX4jUD5lFLGodzx/IhI7b4gtcCqX7N96O2ABu3dSQO5pv+35l
         nFHhEH2yzMF8oIJLrHjQiILk6Gllx2f9djSQm1ocQc4qQkzdetRUHw3yXIosTwIpp8bJ
         IU1ChG5gzLpaXw1xkUf/b/dmEQzUBogD3BVgBRcE4DC2vQZDTAMYVXvxb8WOb9DqP6HD
         XwyW/LoPY9BiQHyuTkT5XOFNeTCWeWV3/fGNIcrEi2HVXD1btrpa+AQzgH/l3UmcmJ/m
         q+0qgrfZGCIE/E6/fzHEoqkOpl6xnZpgGw7uJddpFeY3jit+axSoeiUL4qAa0fBYWTXn
         nPMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057571; x=1797662371;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rC5tIthecBYk7UVJSO+fVYSlx6BVt+E8hYnbiiRi/Q=;
        b=FiQV7lNSqqVlO/7IxXOrf8dTiIg/Y/IE57YlB7rGvXxtgyGOqprJ6sbR24o20+yTlR
         WlbvjoT5Ce8ECEE/ZBX4cXotYEgOFBYQz004DTJeqiEhN1MM4voEuaKmen2zrUJ7hL+1
         cKcSGlzIYlx3Ivexi4BazZQXpku3qNAU5H9V83YMMbvdiOxeGWlNCKWF+YNOyE+5cl23
         CPo7ya0gNgr4i7OOu7hoTOVxX1ibdZOrwH2w/AOt/mNSKwjp1HS084Eccdm6OaVLMavN
         UySNGturXNn52BZmVMBbLzgc+4iNQDvd628WelU3PwohGBdMs1DDAxpzrxsShX+T6bI9
         Q+Ig==
X-Forwarded-Encrypted: i=1; AL+hErE/ppBxuyDVSBVDRt6PyAndwf8KrUFM4JugINHGknQAe5DuFusD6oaE+adBwSqYvPRFB7X89Ro5J9u+ZNi0pyoXGQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/efMB2YEfduJdrvzM3dSERJ8f+Pi/HYsVoE6Giyeg3p/X3YIJE
	feq2+VzUD5rvnwxVu7eCaKslq1REQGQerXMJLRGPLWlxHJhC0HbRAo1ZafqFIU53VcIpdLHVUx/
	Ic+K9Zf8eZS3CnIgV1t+wbhN7Lb4aeaQX9eC9
X-Gm-Gg: AZFdTZfO3NnrrUkcn5elEyRBQ9tlyQwrxhlXoMeoq8IY5g0gnsOqvc4hi0HjAVH641n
	MK/3adOFDbtczTXDnItrl5++zq8FadsQ9juhjUCcpG+FHPH4bu0+8QqQNc6i+ouzRw1KN9MR+6t
	GdCyBn6pnTDPSFB4Ts7Bv7L1FsR4ef2A6OZ7aUIONPaLWbq1hxQALUAMJMG7itpralgwrHMtJYo
	8GhtlIQZyHObxgnlplkJ7j8OFt0bS3zVeUOHV8hj52xpEPIBmp6fimq9t28b6ZL+YWSpU0TgGxk
	WcCR3iUJwhKTHdIFOqW3oBFaTKv1te3ug8Onf6yNdtznuXGiCKj8XbQ855UCjwTNSoSAZtAYt7n
	YYDss31DMq5MqZlKk9Uzaz7PlnryTMOgDa8IstegG5CthT+4CX7uNInz1fgKc+/IAIvIk
X-Received: by 2002:a17:906:4795:b0:c55:699d:1b19 with SMTP id
 a640c23a62f3a-c55f397dfd3mr11208666b.21.1797057570990; Fri, 11 Dec 2026
 22:39:30 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109103312.7235-1-inki.dae@samsung.com>
In-Reply-To: <20261109103312.7235-1-inki.dae@samsung.com>
From: Inki Dae <daeinki@gmail.com>
Date: Sat, 12 Dec 2026 15:38:54 +0900
X-Gm-Features: Aa3M54qvSECVrLbj6Y5qkjaaJOplzm1tEcuESVR-FQiIBzR6E2GxVpvyGWCvhyk
Message-ID: <CAAQKjZMYkjfTQRQKrjvK1yrBawv+DaBACTYh0jjjf1FvgFfW8g@mail.gmail.com>
Subject: Re: [GIT PULL] exynos-drm-fixes
To: airlied@linux.ie, daniel@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dave,

I'm currently preparing a pull request and noticed that my previous
request doesn't seem to have been picked up yet.

Would you prefer that I resend it along with the patches that were
recently submitted for review?

Thanks,
Inki Dae

2026=EB=85=84 11=EC=9B=94 9=EC=9D=BC (=EC=9B=94) =EC=98=A4=ED=9B=84 7:33, I=
nki Dae <inki.dae@samsung.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Hi Dave and Daniel,
>
>    This pull request handles FIMD DP clock runtime resume failures and fi=
xes
>    a scaler runtime PM reference leak. It also fixes HDMI EDID and DPI pa=
nel
>    node reference leaks.
>
>    Please kindly let me know if there is any problem.
>
> Thanks,
> Inki Dae
>
> The following changes since commit 19e67d977d3d4d0c54f03906ef578578190db9=
e1:
>
>   Merge tag 'amd-drm-fixes-7.4-2026-11-05' of https://gitlab.freedesktop.=
org/drm/amdgpu/kernel into drm-fixes (2026-11-06 10:43:59 +1000)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos tags/e=
xynos-drm-fixes-for-v7.4-rc3
>
> for you to fetch changes up to 869fdc8ba846ee6fec452cc34cf104f9f7142113:
>
>   drm/exynos: dpi: fix panel node reference leak (2026-11-09 15:09:05 +09=
00)
>
> ----------------------------------------------------------------
> Fixups
> - Handle runtime resume failures before enabling the FIMD DP clock.
> - Free the EDID when the HDMI connector update fails.
> - Release the scaler runtime PM reference when reset fails.
> - Release panel node references after lookup and on DPI parse errors.
>
> ----------------------------------------------------------------
> Avi Weiss (1):
>       drm/exynos: hdmi: free EDID on connector update failure
>
> Jiale Yao (1):
>       drm/exynos: fimd: handle runtime resume failure for DP clock
>
> Wentao Liang (1):
>       drm/exynos: dpi: fix panel node reference leak
>
> Xiangwu Lai (1):
>       drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit
>
>  drivers/gpu/drm/exynos/exynos_drm_dpi.c    |  7 ++++++-
>  drivers/gpu/drm/exynos/exynos_drm_fimd.c   | 10 ++++++++--
>  drivers/gpu/drm/exynos/exynos_drm_scaler.c |  4 +++-
>  drivers/gpu/drm/exynos/exynos_hdmi.c       |  4 +++-
>  4 files changed, 20 insertions(+), 5 deletions(-)

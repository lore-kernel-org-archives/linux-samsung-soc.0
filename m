Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630682;
	b=jcV5Uwzr7YuSB7fpVG8+qT70/nDdK1f/6pCIZoGmkkB0slkpGgytyjJB2PWMjl82UR/1
	 wAolgBBF26TrzE50cozR9NP4hPuO48RyOIV/zAvMTDPg8eutFCN56OGAX6vfGYQRabF0C
	 HG7dsOPOMA1JIKNCLTsKM5KtAMgbx8y46PiI6x8WdrHF8rLXfyvlRoxyxWVXfYfWrfSD5
	 Lmis6nh8ymc9ilJeUA6bBBbPe8fHGLkX7vOnJEeDCuEJXGlJ98OhpQra3ONPZIVxk9oO/
	 cxyJBPsEfb0s+W2XHO7t+4S2LEZCddCsqEstCeOcD+SpCsh9qCN/nQA299CifYlsNaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
	b=Q4q6lWPdByaUlrTqZ+9k9Mr2LYFrCcUpSeOwMxQ4PUSJMwQcg+MMmohso+vwlN6XyZUB
	 tr8b1HiresXKZZkHXjXvgvGdNGG2OxZvK2uB9ZG9HrtujG0zm6Pf1amLBmpvHmxB5hN6u
	 JDsxWeByyUve6K4jxL3WzcI/hpYkmRMLk695afs/kkPUCimPhC/YmKZ0lpiyZr8596RT3
	 U2pvjTVMNWWbsRJ/3kFH7SwHSTlQAj+wcOwZpHi9Q4PszkcbzhsHVP3mY7N8OiBT7Mutz
	 o0BKTOEJGXId8EthAbqtIU2GmUiJJWe8v/5nEV/ojP0f3LK06I8NUSCpJpyiH4Vq5GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED97B606A680
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED97B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3088022a12.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=pt/A4xlnXUPp5r/CeNrKWZdUqY0lrpvhdLSl3pV70RWwtzJWnCVY2JYB2LVNfvSsta
         a9mC27kr6MjlpYyrh9vJQ2Cwvl4f09hJBp/FrOm2lm56nmMj64PTA4TJAUQPbNljpBUI
         IZv8CB1vjXcx7TN40GVnqfvM/F3v53Bgyfnj3kYTqK3xGiU+HWw9LhE2cyy9LE8gC+wm
         cjnYw/oTdmrc3Y3phutkmZwIp/If+9yoBLFPfmSO/aKX9ffxifmmjln7UNVkbs4jcm74
         AydS5GCWo6b4ET0BXpAg/ftFYZnUa9WdRhxGwogOIV64SJNMPZlyjcPXdAOz/2q4lWtF
         jCkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=aaacTcVMnelt0V0b/HiUs9E9eA5P/sGLv2DXN8uqJ5k=;
        b=Fl8QguZYNvk2KM7zm86ukyyt8TJME2WdIuVYR6epT87ZGGlHaGt3xdZFxA4/KF4aG/
         vepg+62LX6UhBvhR2ZxhjCwxYi2P89HGhUs5svkpKzEZrySRN2Zkc14LD428LHAtQ6vm
         cChKf7uPmY4tN0JI98muw0lUEYkOf8oZiLA86qYhdkzMFalEUG0cZEW+1Fq4zVgCzPQQ
         EqaQRcDG61oOfbXyv/DyyCMI9/AjwDr7+jc6eYRzTepxi2ohIvv1Umz9q3+fXl+0uQGd
         ejMkBYT0jh19C4jfrK7DUVxUpcEXF+QM0A+ge4mkV3speujgQiB9FtuLHs1hgijVguUS
         7GKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=P5Maw209lG7IYFWUoK06chLCe13TacoM1moM88Qn4Ge2zObU5YsUGbiPd4qHONwgwn
         beSrzJSp05APHsDi1m805SKM7xesNeUJv6Jj5Su4SwjvObpmec4o13gu3ULg37qXxmxr
         ur9mITtyrKQMfZTJsIE273vRq9f/7Phw/YZMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=YJ+q9b4m249CsiAXlKaklKFw68Zy3UMUFePoEoo2m2uqw4nqjd/cJudkpqK5UcZFY1
         8T2s9hxWaJhymXLek5mReXsTxA4mOpBc/oQELK/y93pkM6V4f5A6l6tw9KHYje0WodOx
         6VinM6/5Z1rqpWj4HMNjYotFqgKdezgiYqx9H17Y0SGQ51W7obIey6frLipdTSy1vTSJ
         agBM6E62/onLuMxwXsjcpdF+oQrQc0j3CRdmv15Xrin5VypbYY8Vu6Knq/vpeBPZHceh
         W5kbSmD3eXcuv6UDooOrGX73VWUgkQuWtRcQcCjZvOjI/8fKZ3+rdXiTdpBRsKidhDg8
         xUaQ==
X-Forwarded-Encrypted: i=1; AL+hErEjoKLOWwEMhaNIPB+M8sZwNttwI9gjqgkLZtumiHmWQ7Q8F8UPyUTTojbgB1tvnScChMBz/iBiDYZ4E6KzJNR7eg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFufM8e4KaRMrCj0Y0Qyaq8P7Fx98YEFl+SRhcTQAUUljFnXsfi
	pTa5/EwnGqVCX5pNSXlJ+lDl25dfh4zNvryYd1FCXh0PkAyvJZPGjXK4IExwn7l4EAg4T4WShc5
	cJ0L5bc9kRzoPI/lSsdZzameJitvhslVgo7HNSoa/
X-Gm-Gg: AZFdTZf1GWDaUY7M7L9aVhwEGnl+wqUKwZKkY6CI3mHjNNHsZILUNC04kG96UkwcPs6
	BQPW+8rBj8H6794btdTdiBNdyTmoyA8KOU3mHnj8ZiLER/AdpDiHBAFY0aJcyKFIj0Ht407sVOE
	kQgFxgryPp9UDX3a8R2JjgN2/VKFTlOiAunkm/+GTGTtzC7WhzbHhVNVODzUKgYpRaONDpWQje4
	FXhDopbsLYamRT3+tOM/glKbTyX3NIxPzvBcPjCywQOEj1Tqe/AWkvC3VSo1mhWu4yhbvJ6R+Hy
	v+dk+2DcTA5hPzxGr0uzeybeAYXxKmIE9dDTzpQV5nX+gI41fgcOosX31jqFLp5uj2veuy/5u3r
	dHCZIb/qJLQzHKe2oC/Bz/1zE5miRZY4AZVxTtACtpBK+B0Mh7ka9v9hfjwlWwolgSC9Qbz6R7l
	AvmqByOUArx2h/7/2i
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon

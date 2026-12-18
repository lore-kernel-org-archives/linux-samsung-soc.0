Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613570;
	b=GN8gxgIqX46L5tHnAU5RP8lSbtUpD2EXjYjgR5z7vjSJMrtolg+x208/B/JGL1F9o+sK
	 AQ0YJUvQ9jbILreb4/ofy+Dw03CdQSW+BeAe2sM/m3KwTYTx+yJjkQk17EHZG2nFh9V7+
	 AsgnFQPkH3LKdB+fM1ZMHT+wa4eO0llLEjj0JHWp7CHDt+5eXALv/RkZ3q2J3kNepGN1s
	 r5xPr9bACThHrb/tqlQSWSGONGH/45rjhvHO2Zf9nrKdgdtZHfqqhA+vOW2ZOeEN5PiKV
	 ib5+bgceULk3nM5wkayO8Ytfb6IKg1Ki6ufMsdhiep3oK8VyLKIqnJ4yEBYxyGsz3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
	b=CisOZOuS6m6B6HB/2vaCfuEjwXojtgKjwMAPrzb5wgqZ1O+AUDQtbYVhGWX6OergMNb+
	 jxsA6wY2qgmOR073gOlfdlCB/SA4SDyG9GTZJf8cuZjQtO7izPdJPi45A7the9so8+b6J
	 uJCzHAhZG5aaE4hwytdobqS4A/vKNLOxY4lAzKwt95ueIU51YVB86pFgwIu9L4XquQ1ik
	 HiuWtJdWwwKvx/YXm6RtSVPDOrUxhJHVeKk4DBc4EwfCigu8U5f0p2DHFqNGTsRhEd0jw
	 r70o2Ngl+OxAU0OrRXrMQvC/Y3JE0hWjJ30HHXxtUUr/9r8xaCSTWzK+D1uq0/Y8vpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Anwq/v5t";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E375E606A32E
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 17:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E375E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Anwq/v5t
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b7839816d1so2992343c88.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 09:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797613569; x=1798218369; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
        b=Anwq/v5tfXbtliYfWmBbu78aMOK6FVO6DWM+lJrDZbV+/EAr5zyPYOuyoMKTi8n/gF
         tYDpnTQm5p3wVxtD0H5evaSC1QcU74NEE1QLFzrYXyczlVMGxuyi10cSE8beC/2Qf0xT
         5XdARAtbDf2pWofYG5bnzy84XaaOjnWiSbTlk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613569; x=1798218369;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
        b=0XBkIRKIIJltSq5e7u23lwwCQpdA/GrR85JYiXzVsTfTVPBqPeUstjvAFu7tHrRSSB
         xNx19Xrvs39AmyKNF93kEZEhll/enQqx2uAS6jwoBAgnIFjL4I8LTZYeBBdwlCjp6J9K
         cmlpmQX8YPjcfZ0KCrY3wjetYTCsJqP8Qh1zDV64hyNej0TeJJH4nPVTsD01ntUG3l1T
         DDMqe5w/RbpuqR94SjdIn7Gxl2MX/2km0aGI7I/bdCWFFNYhsm1a8fgPt5tI6xIniozP
         NhC+M5SVlZ8z7wnMwSOqofa+6eHEhRjgCj3IoVT+Hrq/6p0bdZoJQP8D9KzBJkKZWmvH
         uFVg==
X-Forwarded-Encrypted: i=1; AL+hErE24PqL+82nlSeK7vWeY1NYTYGBRh6+OWde7efTe62rmgsUux9FaOogeA4SI4tvNEJHoKcktzDtrQqXX39tbz6cPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2irEfjBRnOO/G8MGnJqwrq7894chs7ArlevDHn1T2gv2ndKKf
	283Xa6RZ6WkduOZBTyQHbuszp0GPDhzQncc/p/40718pO/dpJO2y28vkSvAs9POcxQ==
X-Gm-Gg: AZFdTZcWTOf+j6PkPMz3q0c8o8LTUdVd8/xyXbRSe284GoGy74JzVhOft/VNo8+o1Id
	qomlyPh2EVwznEd4ryClsbk+4Sy+AZrclCbBkD03SAbOJK13BaIe2ivEWbPXF79bLeGUGWeh1PD
	ePVDgduozMPfGxkBJpDbG6btGmLsDa6CaJ2dhSJEhixmZ0gJspDAOYA1gOyC1bDJL3Q0cVJO9YW
	zX++DTp93VqKUvLQadZXBRFJkm3+ggxiN35NP5dB4bRiMnP4eXp+NzRUic41DAm+vDQpA5nCAFW
	HSSWI+yB8Il1NJ1V+JXYWs5ZfzZnZG59PpV+6+8FzdX7ZYAYpfHgXxekB9yQmOSJ5FHUE6NjbgT
	2HJM/TWheCC9eDcoYEa6M9pYa5adMtkqTh9JpuVGVgk4EDfo0HI1lb4of/eGT/vUG511kVGcyyM
	AgSL7jF9/QlBhxgjBIYlhHKJBLl8nChqSiTjrewyeEjtHH6uGBRqyJnprdzYiFtEZTV8jo6Lfdl
	QMD1g6g6iNXWgJYFfLyMomn0HCEyAbmrFvBqHu2YMw8gJKQaLYCvdaviFomWzKyyv77UjbzI+Ei
	9wRsEWG2TUknrFBMBTYjvGzA50RkNd5jqwk0Y9hR6PfbfgK+0lK1iWuJd9foqgg/MxOMZszH16S
	/5/ZDAYM49PzHuA==
X-Received: by 2002:a05:7023:c9d0:10b0:1bb:8e57:ef0d with SMTP id a92af1059eb24-1bc0a40ceb9mr6027305c88.8.1797613568977;
        Fri, 18 Dec 2026 09:06:08 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:e8a:679b:13ee:ac57])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b7841bdb5csm27383161c88.9.2026.12.18.09.06.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:06:08 -0800 (PST)
Date: Fri, 18 Dec 2026 09:06:06 -0800
From: Brian Norris <briannorris@chromium.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
Message-ID: <ayVn_tMn2vUQ8Z0C@google.com>
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>

On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
> A dedicated mailing list for Google Tensor SoC development is now
> available at google-soc@lists.linux.dev, archived at
> https://lore.kernel.org/google-soc.
> 
> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> alongside the existing lists.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 08f70fe7acaa..409e4e1b0fe7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>  M:	Peter Griffin <peter.griffin@linaro.org>
>  R:	André Draszik <andre.draszik@linaro.org>
>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
> +L:	google-soc@lists.linux.dev
>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>  L:	linux-samsung-soc@vger.kernel.org

Since we'll have two soc lists (Samsung and Google), does that mean it
doesn't really matter if Google SoC stuff all goes to both, even though
there's a pretty distinct line between "Tensor built on Samsung designs"
and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
etc)?

As a developer of "Google SoC" stuff, I don't care -- I probably want to
see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
would think differently about the non-Samsung-Tensor work.

Or maybe I'm thinking too hard. Information overload is the default, and
everyone always has to apply their own filtering (manual or automated)
regardless.

If we did care though, I suppose we'd want to split the MAINTAINERS
entries.

Brian

>  S:	Maintained
> 
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-google-soc-list-dd95a929a40f
> 
> Best regards,
> --  
> André Draszik <andre.draszik@linaro.org>
> 

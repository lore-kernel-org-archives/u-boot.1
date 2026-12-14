Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D961606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=00b3ywr0;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=knRpa2rC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F6636085A;
	Mon, 14 Dec 2026 16:39:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OfmaENPSOsTM; Mon, 14 Dec 2026 16:39:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69ED5605E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266374;
	b=bzrhobxVL4BJYRQD1fSVhTAx1995lm0RrrnQV21u4L1gMRrKlrmuLUGpFUjNNWk3Lv5e
	 ZwiMtWo9xb/QnDHPTH+lcA3QVLjMkfFWvljS3aXKrlAL843hEl6hn5zrK8pcctOabTUPN
	 DlAtan1r0gma3ET8KNn0rgP8vsPw5Y0BLVsj0zzQU10NVcnBiCBuUgypqaXZEl7AipiuL
	 vhJFswOhiOE0IbW20v3XSwRKKcyf2ahHSjiPZPnr1eFsEPbaVIQcLXLwqmG/BKuVqK7Zr
	 TIuUWnaAraxMfUNPVdQghnd8Vafz1exsroWou79zZmVu1DCnm8cXG+KLlqHeHCKyu/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WeWp8yb+6pLc2nU24wBB/hCxJRQQxv6iXoxTC10AlJE=;
	b=h4R/PViZdd3dxnfReIfNr53Y8z1Ufsv1s3SItDMDXdhgJBsId9ECCcvp7LPF6DCd8oQe
	 EmobKea/BJLL3vt4A4fSHgoQwL9FrnSjP78zxrTZ3DLRxhN+3H8L5vDFVFDecCfbDMYRd
	 mI34FOMRTTOwokKkKQqauqr+otojyc6YAxt4TGoNz31AvdcTnN8TqNAI7iJGQHZeX0O1s
	 T0QJ3FR8fgrFHbX/9kLwhwQgc34SyWSxcBJM3RbaKlyj98QW5sfRHJNAx9OYvHbghZ/8V
	 GXZe/sZiFSK9BmtXNMxVrNeW8ejb3UNAzxPhitzv8Z0/d9c5v8ivninVSUO5ZpRc+mw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=knRpa2rC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266374;
	bh=WeWp8yb+6pLc2nU24wBB/hCxJRQQxv6iXoxTC10AlJE=;
	h=From:Date:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=00b3ywr064nSvmBOKEhCsb7dvd2uGiYYI67yfYAyvpW9WS0Di4jIjThp1/PDjNCL0
	 tKhOMwT3pSUh5FXZA70QFaS9dEmISzpNGO3kbAdfujmhTD1/0CxQkcixMIyFi/zyLb
	 S/9hwe2TrZGrxZ+06gRTgxTeYn+eKWYWX9sjP1RZprYAOuA5W+/6O62BZ6wgUvxGuq
	 iXVdaYWlezCKIpELod7wBXTMvuKUny0IH/ymjy/YouEi/tKD1FWteNGvyrU0by0sQR
	 7cKPGYfYuY4Rij7R4qoksHnbN+AnIMcCtE0M8bGpvzJwH/yDKHeX3sXzSh0PE3YMnf
	 BnDbY/TaT1rQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69ED5605E9;
	Mon, 14 Dec 2026 16:39:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 964C41E3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:39:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7C90F605E9
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:39:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bl9cATJgr3uB for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:39:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EE59C605DB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=knRpa2rC
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EE59C605DB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:39:30 +0000 (UTC)
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 2003F3F5D9
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797266368;
 bh=WeWp8yb+6pLc2nU24wBB/hCxJRQQxv6iXoxTC10AlJE=;
 h=From:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 In-Reply-To:Content-Type;
 b=knRpa2rCtXEq0nfc1whNySvVdwLicRDFOC18ARkPrsZ6QlrN/Qjj4w8K54BQFs5yU
 hp2mi9jnnQfyI1b6fW2VXQkSFXExKVDhWO/mtZ9jOlHHMXIo4g5dKMj5Lf4L510soE
 5/2vEiHjUWwJKDhYzEEHPiveTjq2054w9BeZMmAAV0agb4V8PJ9yz0xvwJbfWVzrw3
 CXtUfSSCmfrSGSdk8cqN3Uy9j+5U9biLufZsrv1NyyE44ESRXOQqDLQfDDjZeRh+Yn
 yeyTtLMKs2NFkoiPhXq2Mu4oGwVRNhpI7Lnhoa5FR37yz/Es/lj8K4aT8yjRv9Rk2c
 N8lSvnDBJn0YURwnzGASCVlpgpZeSTKuTW4KOCzbpD2s5PTMkPNqAGbiYki9974+0+
 D5yu0QJRM4S9jumw+dAMCULfvH0P5hYsXF3m7W7fVxzNKMbUBI7mYHjj4mB24uAg/a
 75q4EXVFrfN0aCBGdz316MOVd2qLQ6GUAWqY7tVv8VpeXWswrEy7Z1+II1J8emzUlL
 1FHQoaN5S27IuyliUiEnOuKHQD/F8jE6uATfd7OPNACAyNSCKr+rLkuPtmMvcWnGKN
 NZ7iNQk1Bfdj2j4S9umL1SrCFXg8OC3L0oV9FDa9MVJKL+4QjawxIIlt0TXDU1coKi
 enB/mUAUVANTROHBtqBmPGrQ=
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4ba01393800so6222735e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:39:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266367; x=1797871167;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WeWp8yb+6pLc2nU24wBB/hCxJRQQxv6iXoxTC10AlJE=;
 b=n0mg29yWtcA2+jtSjcByW+P7EoJBUPt7OK8Ktjk4MKaOcyI/X4J+R4I5bqODP+LpMC
 X0N3Ji/pMLYoiyJJGxT+X3ae7RWn3ex0I+Nw1572eo2FdJ4J9pU5IZKil5RupP4GS1Ox
 QP6vK4QwUNPH7Yev7H65mBHvnvGvZIsCUTc0JRgC1EffMJarbwiSZFv8n5yJNaEZcarl
 MrInLFBNY9Rkslghf3YKlg6BZcKqE8Dzn3I3WrviTY+Rm0HB6Kv+y7zgjvsetRM2RHmQ
 +FoRE+6qN2Y6vF2rbkXKyC60fBnfhTgpagiXUzqQPKrpU3Vpjp0GswAT1BusZnaNBdgK
 AsKA==
X-Forwarded-Encrypted: i=1;
 AL+hErFYZtZM/Asp5OG2H8quU1Gd8qZV/d5egNemYoBp1Al9A8rR6dMKIv95W0gKeu9RRoQAXnRhEDo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9Wkb1zJsgWSe0Nf5TXSwDwN6S1xcg7XYtfsqHxh2k90YUaYSvI
 KjI3Ps+jn0C37hbGwgh6W30FcpyB/J/wjGTz7o4r4gJl4MYXFw+Gnl9u5TEphTEZZ7gpN99g6xU
 mwmBgj73hvnT0cf6nHLC/nBWCL2Ow1df5Gy+pAYhgom6B6ynGwAPTiJE6bauctgy2hlNNdhdUR9
 oBFU6kl7wNTg==
X-Gm-Gg: AZFdTZdbSkYp5RxzCLLphOmr559VCqY+Z4ZMzqGg+FCyZMLAn5AlQ7kcmZFb9qyYbdy
 XQ/IeZZibkO5B/z05TCkqruIt+oGXLR5MSrvw9bvdjbUl/P6uGppEACaRneE1KtebLhCN3IdesS
 nmzaRULH36gkhqOzIDNT8m335SNUqwikiDd7owrxQEJMbzpkq+lgUStCYDsAyIWRBpDpX134J4Y
 equ8GL3cCIe/qHysFRmozVZaM9uI2KiGWlv81fO7C/8RoIVraii8V1ZKPo6CuG/fAx7TEgp3WHE
 a6QcBLlIJKT5xTL0zmffk07b5npxQ53rSjWxU/LAXydSYFWjAlyAussBQu0E605JA0dlM30M7aN
 yVMbsQtairZrsJEoBj92sMYSJBGaZwAitsqqJhXrlL9+k5Ea6k41q+b0oLO1Em1b0Xd4ajNN9z2
 ZLBIF+nRWm7NjmBAhdyZBGGuPMTocP4tJ2prD5ohJWnEE+mGpnvXORtsNN
X-Received: by 2002:a05:600c:37c4:b0:4bd:828c:22fd with SMTP id
 5b1f17b1804b1-4bd828c240cmr58896485e9.29.1797266367639; 
 Mon, 14 Dec 2026 08:39:27 -0800 (PST)
X-Received: by 2002:a05:600c:37c4:b0:4bd:828c:22fd with SMTP id
 5b1f17b1804b1-4bd828c240cmr58896215e9.29.1797266367310; 
 Mon, 14 Dec 2026 08:39:27 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:2547:5da6:bbfc:626b?
 ([2a02:908:1242:30e0:2547:5da6:bbfc:626b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d73add5sm11599507f8f.57.2026.12.14.08.39.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 08:39:26 -0800 (PST)
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
X-Google-Original-From: Heinrich Schuchardt <xypron.debian@gmx.de>
Message-ID: <ef835bb8-a809-437a-92c1-c003bed6dccd@gmx.de>
Date: Mon, 14 Dec 2026 17:39:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] CI: Dockerfile: Add inkscape
To: Julien Stephan <jstephan@baylibre.com>
Cc: Tom Rini <trini@konsulko.com>, Greg Malysa <malysagreg@gmail.com>,
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, u-boot@lists.u-boot-project.org
References: <20261214-dockerfile-add-inkscape-v1-1-2aecbf633778@baylibre.com>
Content-Language: en-US
In-Reply-To: <20261214-dockerfile-add-inkscape-v1-1-2aecbf633778@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 16:58, Julien Stephan wrote:
> Upcoming documentation build fixes convert SVG images with ImageMagick
> for the output formats not supporting SVG [1]. Ubuntu's ImageMagick is
> built without librsvg and falls back to its own internal SVG renderer,
> which does not support many SVG features and fails on several of our
> images:
> 
>    unrecognized color `context-stroke'
>    non-conforming drawing primitive definition `stroke'
> 
> Install Inkscape: ImageMagick then delegates SVG decoding to it
> (svg:decode delegate) and all the images are converted.
> 
> Link: https://lore.kernel.org/all/90DCC006-F76D-4A92-997B-2A8A585F3F27@gmx.de/ [1]
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
> The upcoming documentation build fixes [1] convert SVG images with
> ImageMagick, and Ubuntu noble's ImageMagick, built without librsvg,
> fails on several of our images. Install Inkscape, which ImageMagick
> then uses to decode SVG.
> 
> This should be merged, and the CI image rebuilt, before the
> documentation fixes.
> 
> Here is a link [2] to a job on MediaTek custodians tree with inkscaoe
> installed, fixing the build.
> 
> [1] https://lore.kernel.org/all/90DCC006-F76D-4A92-997B-2A8A585F3F27@gmx.de/
> [2] https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/jobs/175531
> ---
>   tools/docker/Dockerfile | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
> index e666714f049..b25ade7be71 100644
> --- a/tools/docker/Dockerfile
> +++ b/tools/docker/Dockerfile
> @@ -94,6 +94,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
>   	iasl \
>   	imagemagick \
>   	inetutils-telnet \
> +	inkscape \
>   	iputils-ping \
>   	libconfuse-dev \
>   	libengine-pkcs11-openssl \
> 
> ---
> base-commit: c25065766cc23b058cd746b3d62144bbe258a5be
> change-id: 20261214-dockerfile-add-inkscape-236f79804918
> 
> Best regards,
> --
> Julien Stephan <jstephan@baylibre.com>
> 

Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

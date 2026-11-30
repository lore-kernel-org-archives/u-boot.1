Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EAD606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 04:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=feyozKsk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdwmReAG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4BCE880AA0;
	Mon, 30 Nov 2026 04:40:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KdEiwdNvzBLJ; Mon, 30 Nov 2026 04:40:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9753480ACC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796013620;
	b=BpXfuPv88OEOhiXjPKP5Taq6AaJXx2vUHd2PDDM1wMs6OKbvhbUxWkzx+1K5gsBRqjBt
	 MAxuP8nKxddbyhReVe7oBw7O1LFLXWn1nsS2puqsQeb2kXRtkjWaobsLyE8oaC+xhW4Jw
	 hO2KaIZh4xnyO4X8BDYphYYX+CG32HfcJ5BAtRjCTIunfMWDZRzWhd5SOfpCU0T86CqVn
	 ggALTDk88TNfziLHP+NkN1+HhIz/Ty1A/PFfIT+VTfN6BebvneKqLdcKc2htsW6fgaSRP
	 stHRqUJtjt1Kqwt7g8eJ/9zfaHco3aOxbxWsTGPqPPGCfD+nmLIhb9DA3tDge+xmI3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796013620;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ha6gktX7CDHou3QysuIS7mtYcdxkVNjpPOgZsyujbFE=;
	b=BK9GSOEg12cfF4wMiXDfRi0iEjL6y1VNOStMmylxNCV9VBaN8jU84ngTFhvHWNEsjFxt
	 I4IFEbrZjQRvW7ab331uZld7hM6C2Flq/BprgPkHGgFvydFwyH7ukJJU7Gfbf5ngRON1K
	 W9LF11PadfDQbonZRDbKvEjx5FkaOrhIiPSKxoams2vLpSp5PmAkzF5WybEOxiwEHtJUz
	 Cg9hAN/VHJP1JN9kIjFIvYoNij3O1Hd2rwuxOnoa0ftGTMTYjiyL4kRMmoGd3IAQnK+bo
	 7MukzscOI7DjnLBKG1J5nob6FaA7r8ZUuVXH49O/xv1MVSsshJwbVeLLTYPHXIRrwAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796013620;
	bh=ha6gktX7CDHou3QysuIS7mtYcdxkVNjpPOgZsyujbFE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=feyozKskATcMB55DAJIQQPiWwGfR/DjKEjYnGBbx51QQm8quu32/nTkt9A1WS/sLr
	 DO5a85xeERJaREavq+fHg2BdqyrBKi0gXZA2G40ha8eTmvx06VVCnxm5WLZpKUeoGd
	 NrHuPRByoew6+Vsq9ZcLuSQlHtg1fU03plqMx+bw1ob0o1jbC52MfA4ydQ4s562vI+
	 Lw2mmdO3AWZmidcygE89NGMqvUfy2qtF0RaVn6ZakwR+9JxBX+CyDWR5rrivV9uDXy
	 BxufeCCZShbZjQ5kaOLF6Zh0dmw4Wa6zH5XSKx3Gc0O0n1LwHoJya8YNjaGhHdRwS7
	 FhyXgawIOounw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9753480ACC;
	Mon, 30 Nov 2026 04:40:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 93DA3D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 04:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8598240081
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 04:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sA6RB55aaNpT for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 04:40:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B316E40071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b130; helo=mail-yx1-xb130.google.com;
 envelope-from=mibodhi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VdwmReAG
Received: from mail-yx1-xb130.google.com (mail-yx1-xb130.google.com
 [IPv6:2607:f8b0:4864:20::b130])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B316E40071
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 04:40:17 +0000 (UTC)
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-67c6a0abc2eso10335771d50.0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 20:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796013616; x=1796618416;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ha6gktX7CDHou3QysuIS7mtYcdxkVNjpPOgZsyujbFE=;
 b=VdwmReAGUzANtSE1qjATYMWCGEt+3n1eXhjC/TVDJtRca7w8Z+OyTtn2qXrUXTK2Mo
 FYhOZScnVD9kfA9+QhfqxWXc1DrVwYQIG1du4tvWaCiboDgvHAFdVV7Yv18gGFdBGlwI
 XNrlHDQYdNG7Bqte8WtdCHYKdj4a+gv3Z89iE06ERp6PwGraaNtoVGr1/Jn0Zy03IRdv
 FddipgY/wUXmxBIBka0Uh8Ng6kRvE93QRhDJJIjRolK2Gyi7oWPZYGz4ZlvYO1nARwgw
 YTu0L0L2T0Op0thrAGd8YtjmIqHbgzlQKtMx2SqBSeUn/CCF/QItgUknXAi42rvB8kgQ
 yY2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013616; x=1796618416;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ha6gktX7CDHou3QysuIS7mtYcdxkVNjpPOgZsyujbFE=;
 b=xLairBR2QdAtjCYCYHZYef4/5oBTEVZroVMoV+l/fwyQgGRRwU7VXY/n7/QKVmTToE
 kgo/H35gFDtroD8bXunPihj0iWBb3abu4RmEyn/3vr7G+h9wvWoC6MRpuXSm0QCHYcZn
 M1t9RmzOy9retc2JRzg3xXtRV+9EStVDoDNgj568O3lHUGiXRo82VmD8pjgQP+KUajBL
 /jA1TVpE4Dnsz0kCNE98XuOOFIkyKW004xpL3SPNQ8ly49HwFpyXTqLB0nyB6VO9UsDp
 OY2Nqq+ar0o6vDEYwZkAO6vzmsnoimL1eqJq92ga+bZzLB8uiobWmScq6RpmcK29gEcP
 nNtQ==
X-Gm-Message-State: APuU4Z/F+UDKFY7jLuT3TJzr/vM71gJhAMfGlk2Aq7Xbpgn1KOc9yW1O
 QxHk2pH2+CBAvbaZMGy3Lfu5om8TVsX5Wb8blSZX7Xoc5F5iGe7vish2f+cOiQDWj5QCtfkNV0P
 nBQSrZC+D6jRpROni/dn5g2+mvZ6RCEw=
X-Gm-Gg: AZFdTZfJftCPWERk9/b03dVjgcbKYx1n6ABu/yE4+6gRqnzGSHDWofdlInoZUsibkKc
 V/g3DU9KaXN4EH0oy/y9DuEFSKP0JOMBccHXOmvpFVBmZxd1IpBen18pkhyPxSzxgiLhKcP0dSp
 P2RBkRSux4YxmW/fVZjHFMxEXU/e7Z+KN5J3gFe7tEWeC1iD+yuPy71CErd2flkL2PeapSBaezk
 8SDIAv16NmRHoRqNcBSeziZboSkb9jdlqXo6rhB5EPJw/XaIFzUZSwjRdTngut1JvVJ/SJ4z/O9
 5TPhQsWGnY9KJ6P1X2GUKhqCBzdQ0lhu/9bYRQJONmI1FeujSxJ8wbpU9eNvC5MtOGzqkATl+CG
 iO2S2asx1t7FPS9FkZNzTdWXYuWwzkQ3iDSRs9w==
X-Received: by 2002:a05:690e:484f:b0:67d:b4ba:b4bd with SMTP id
 956f58d0204a3-67df440ec8amr6160581d50.26.1796013616154; Sun, 29 Nov 2026
 20:40:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128235937.98715-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261128235937.98715-1-pepe.schlehofer@gmail.com>
From: Tony Dinh <mibodhi@gmail.com>
Date: Sun, 29 Nov 2026 20:39:46 -0800
X-Gm-Features: Aa3M54r8ATBv4M-3f2s9qttPhkP7PcjP5XsnCKxT7CiW9W2pkLkJO-W0fU9vZ9E
Message-ID: <CAJaLiFxsVvdWrZMgPqJSDJeQuW+B5BtkKmwPB1=kJLzWppQJbg@mail.gmail.com>
Subject: Re: [PATCH] Makefile: Find KWD_CONFIG_FILE with $(wildcard)
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Roese <stefan.roese@mailbox.org>, Bin Meng <bmeng.cn@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Josef,

Tested on these 2 boards: Seagate GoFlex Home (Kirkwood 6281), and
Synology DS116 (Armada 385).
Build environment: Debian 13.6 armel

On Sat, Nov 28, 2026 at 3:59=E2=80=AFPM Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:
>
> Building u-boot.kwb or u-boot-with-spl.kwb on macOS fails in mkimage:
>
>   Could not open input file -n
>
> Using echo -n in $(shell) is not portable. On macOS, /bin/sh
> prints -n, causing mkimage to treat "-n" as the KWB configuration
> filename and the real configuration path as the output image.
> mkimage truncates that file before failing. For configurations in
> the source tree, it is a tracked file.
>
> Use $(wildcard) to find the generated configuration and $(or)
> to retain the fallback to the source tree. This avoids using
> a shell altogether.
>
> Fixes: 6cdd177ca909 ("arm: mvebu: Avoid generating kwbimage.cfg in the so=
urce tree")
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Tony Dinh <mibodhi@gmail.com>
Tested-by: Tony Dinh <mibodhi@gmail.com>

> ---
> Tested on macOS 27.2.1 with out-of-tree builds of turris_omnia
> and sheevaplug, and an in-tree build of sheevaplug. Verified
> that out-of-tree builds pass the same mkimage arguments as
> an unmodified build using SHELL=3D/bin/bash.
>
>  Makefile | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
>
> diff --git a/Makefile b/Makefile
> index 02998e13932..fba78ba3525 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1739,12 +1739,8 @@ MKIMAGEFLAGS_u-boot-dtb.img =3D $(MKIMAGEFLAGS_u-b=
oot.img)
>  # other boards generate it on the fly during the build in the build tree=
.
>  # Let's check if the file exists in the build tree first, otherwise we
>  # fall back to use the one in the source tree.
> -KWD_CONFIG_FILE =3D $(shell \
> -       if [ -f $(objtree)/$(CONFIG_SYS_KWD_CONFIG:"%"=3D%) ]; then \
> -               echo -n $(objtree)/$(CONFIG_SYS_KWD_CONFIG:"%"=3D%); \
> -       else \
> -               echo -n $(srctree)/$(CONFIG_SYS_KWD_CONFIG:"%"=3D%); \
> -       fi)
> +KWD_CONFIG_FILE =3D $(or $(wildcard $(objtree)/$(CONFIG_SYS_KWD_CONFIG:"=
%"=3D%)), \
> +                       $(srctree)/$(CONFIG_SYS_KWD_CONFIG:"%"=3D%))
>
>  MKIMAGEFLAGS_u-boot.kwb =3D -n $(KWD_CONFIG_FILE) \
>         -T kwbimage -a $(CONFIG_TEXT_BASE) -e $(CONFIG_TEXT_BASE)
> --
> 2.54.0 (Apple Git-157)
>

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BAE606A321
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hTWLBIcV;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ANdcdFnV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A019D40450;
	Tue, 15 Dec 2026 16:29:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PXTnE4WF0pdg; Tue, 15 Dec 2026 16:29:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 07E3440471
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352181;
	b=D5Dak28BYjkjjiyMJaqHr3zpashAVBtqEH0+iqYRJdnsjB0hPoMlPRej8AV5hCEYXlnJ
	 O+fMNAFumxb7ZX6FgQmRIyT8+Sd3GgpnHwqWDHUdppKxvofrbWp4Ow5cwfkdprN6KyvrX
	 IVveOvXzTOvxU9JY9vXpD9Vp1l7xAz7jAG3NTp5JP4eTdw3buwd60M5aKas1cV6XN9dOZ
	 6HMKCpS/bhtIsKjq+U4akZbllqlTYQWGddMLVvvWNtdYhaRKgK/wybLz+v/ZWbwPHRKGS
	 Kl07tyt6zpAhPa/rNSmY9psqImxHCt5wQBcGUYVQTYSKewD1rqvMAOyyhLWqrYVhmZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=2OCeITImvpvN7c8/beymlRDl3t+qJp42WfuIdzu1yPw=;
	b=Y6jkEYzBhF6+7/Gr7rLwA+nugUla32mXp92unkRe33RMvZAqkbUPjL9174OOvXGJhUJE
	 K14zcd4KcTuFTim3a4XZa6rIlYsyPtll9ayfinmzWor5BkvtRDREdSYjz5AHVzEc5qQT6
	 BYFZX75mnBXz2uTSsFheHvYOKZT5VQnA2dauy2pKtJqo7jeWNcM+RYYzyQQUTAHTJiMyY
	 iiQGOW/dfts2CWmuok7lPdghMDo1ACI2iBAt4mg78i4ihX0tDwkQViLb7ssptaMttZu4/
	 6YE8goao60aWM/HqvFzm4xQ3PhnblMYV0eagt1nYiiDWkHLv2qqFqx6ZuT/vnCnW0HA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ANdcdFnV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352181;
	bh=2OCeITImvpvN7c8/beymlRDl3t+qJp42WfuIdzu1yPw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hTWLBIcVEUP25kTegvuO8FzcknpwzbPunRBJYQd3P8tdWNR1UKFVcRYI4uhUvVIKC
	 q6rhLz0tWnj+7bniJdqPLAD+BRkcnZf3x9eT/xoFUa9DkLuJ3FB/5zU05l/7TVOlcL
	 Jy0m8zXz2uwWi6FGh8UCQb37a6+Nt2trQKzYRL7ogeBz5sVzrI9SJq+oFzytwCduSi
	 DJuhQ+OaN4l9Nmy5BukQnEcvBF3+2BSCThGekiSJZKQyCZ5uUZFOeaeDDLGlBcmVgl
	 NoCcQCLyy0mSL7k7L+Zyt6cGGJ/nKJdewi70Bvfi9jpj2JbwpvME+7btS0EzbX6a9z
	 JQELyArIreZ3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07E3440471;
	Tue, 15 Dec 2026 16:29:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E77F5364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CDDC4405AE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vGFd1rwwcrPd for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1AF4440450
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ANdcdFnV
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1AF4440450
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:29:35 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-6df5e315bd1so836677eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797352175; x=1797956975;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2OCeITImvpvN7c8/beymlRDl3t+qJp42WfuIdzu1yPw=;
 b=ANdcdFnVU5OvHNr9AvSlafp9q7WSU2Yb3XUHc8RnMk6Q8alx3fEZziDoZ+jUI4d4wm
 dUYhYVBPB3eCZ8sBxBLd0getPbv//OJW1m4pzR2jMbfWzdYOvt0VfmeUbukkPZ/iSzEx
 PDrLMkXiC/x4wCBLG32fCLra3vNCuj5fqLVAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352175; x=1797956975;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2OCeITImvpvN7c8/beymlRDl3t+qJp42WfuIdzu1yPw=;
 b=wq6fpFOuqEI1/6ght1atTucG47hJxVUmQBfn1sbaiafiZ7gYAjvA8WCqOvWdtpm3ms
 l7iqSrOmD8B1qKIX4jXCO43gENvbBg5wpZJdzo7e9mGILWwxhSAmKUOGDzUe9JqGPDyg
 Ldj0uNqLS6DP5J/65OE+rga9E7qy/70rr+rpJrvOo76TXxGji7WV38F7k/QXyMAFunHM
 BYFpK4WOuSLUfvYU8/QDyIh3OuNw2+bTBrV4YpWZz6gpejhBfSacsX4olp/VRjzvMBeX
 l4JQhvUsgWdqhXy/mstqv2vkT6qnCrgL1R1Yurx1CJuLncalvzXCgeMrGKOWulp34eHZ
 UmDA==
X-Gm-Message-State: AB4q+uHxwi+KoBVTNV0XcBBLoXnwwxGwwd6gxsfL5DKx0cntgQZxFFXg
 x3bXCmbSKQXSAOCa3uGG1OwEOvT8SbaTJ14j9dDUggBkDdqb3jC//fQH1eKUA/dMib4=
X-Gm-Gg: AZFdTZffgpouFRgEgvjzTquifggUxhmDr7N7gqwvyonaUi6NVDP0teXmI7QmXhF1AB/
 hmqHodpKvaxN1UUog5tue5FczF3ibk4RFRzsUgGg2Y0isz+BuX3fefYht7jeS7fd7BtKsHiYyLk
 F4bvAHVswC79P8/uzHuQSnMPccKgtnmuo2Q8aUTduSc9oATiRBSztPhxoBp89sd/qL/M7oC3tpT
 AnkcHXNp9BlJuYFn7mC4Ru8Cpej0qEcnyDFccSJY5q3KXvdx+Br0DxHsqc2DcrAcrK/k7rEKTYK
 MaoXCaQSJ9p4pfr8ZXdXI7nFxWXJK79uSLovVWplR5DDmGUFfZxKHpwfl/PoigaDOGpNj0m1nZF
 2QKvLi9N7Gxw6PHvQDslw58204OThJAZU62/O1jUhYFqRG5hoHPgryUnFRxi6iK59Axze8so8Eu
 ptadzOK8qoEKyc2R5nqv+V9dtGwWojJs4RdbR1oC1pLsC+t591j0UtzOIFn59ffHnbfU+TQiE7/
 NmeJvv6K3z54Yx/QFKOayDjc8vKJ7jCOpEd5SVGTgJ0mn2QfyU7t+DVxTEuLxmW2k98Ydj2h2Q4
 v/gJF10i6szK3+Eover4RxoZdFHwGesOyrktLIhDwlAwZ8fk2ItAspMaJxRB801ppxe+yViTY8+
 uqDjxTuRIyhoE3TzLzPP/ikyVa1HJgAg11iGvUH3hnH8kDza5Z2VVI8R/m6Le71rbOGUz3SIPtq
 krHL/ofkAgpirXYHkdVNlRVElA+0VLGdzQHFLzmiImVNfsE4C1ZnI=
X-Received: by 2002:a05:6820:c2c9:10b0:71b:8238:4e2a with SMTP id
 006d021491bc7-71df9ea736fmr1541738eaf.6.1797352174957; 
 Tue, 15 Dec 2026 08:29:34 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa2d7cd1sm2081130eaf.11.2026.12.15.08.29.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:29:34 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
In-Reply-To: <20261213135841.152517-1-marek.vasut+renesas@mailbox.org>
References: <20261213135841.152517-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] arm64: renesas: Disable DM_SPI_FLASH on Renesas R-Car
 Gen3 Salvator-X(S) and ULCB
Message-Id: <179735217410.282827.45579218728649788.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 10:29:34 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 14:58:10 +0100, Marek Vasut wrote:

> The SPI NOR support is not used on either device, since neither device
> enables SPI NOR connected to RPC in their board DTs. Disable remaining
> CONFIG_DM_SPI_FLASH to free up about 20 kiB in the resulting binary.
> 
> 

Applied to u-boot/next, thanks!

[1/1] arm64: renesas: Disable DM_SPI_FLASH on Renesas R-Car Gen3 Salvator-X(S) and ULCB
      commit: 43a07c2968c807da6fed0208d26c7c0691ad739c
-- 
Tom



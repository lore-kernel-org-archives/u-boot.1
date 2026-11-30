Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A56606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EsWRAA8Q;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDd4gat+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 863B14039C;
	Mon, 30 Nov 2026 07:09:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FtYuqvftY98m; Mon, 30 Nov 2026 07:09:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DF8D1403D3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796022590;
	b=LZRe5OAWDYR4TFPsL5xK+ctBIv0FyGMDqWhGxOOGyIbgsb+qSB0X/NY2FPYv3KMA1qEe
	 p324Wj132l/IqPqdkn+x1xLzbdN06CpXMIyaIvQk+q77jeoRYPjlzCcel8oktyllrckds
	 mMa0SxI/jwyoKsE9FoWOXL9Hd160KsSwNKBc/HoXvjjeyiHi7P7f6sG3HQXe1WFudHZMk
	 k74HUzX3cf6BsK+ekqxaey98b8CDC6tfHpHw2r5YqUATPYO4ZJXFI8y4Y5UfEilDXJlX+
	 F6VHCBxt5yNSqMhMMVSekOZ8cOXCjh3/I5X73SQTKMP4GZD177RUQokWUTz60P3NU9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796022590;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DTUEojJQEy3JIEblph6R1bHNeYoeAEpgWE7iOFvdCyM=;
	b=KRfD51Jxw3A9lBhVrZS8vCowL0yr9Vq1zMbarLQkc1G5Hjteh3U34z+CNzl6HPtCEhgd
	 XW6EuyIUFfOmuQvewFJ6u4Wlk25MYWUqlYxuvEvy9Vdi/8dnP/TBeYo13qHIw6iBUnOPc
	 HKgG0/AXuN2afoOMGIUloHMKEZDVgY+ldM/nNFFF+/f2AkdVTH/L2Zlx9uuK3PCgxCKcj
	 iLFPkt3wRJLFVT4fhVxE2QWHy6VHgtt1SLcxhHXk9rWyqli0l9BBsIwlFkrbUe/DjVMYn
	 BMoZCI+YTYHlfZbWA2sY3jQghyFVbbYvC57FpYjpkYcpavdIi2VlkBV5xyQcwVf1CEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796022590;
	bh=DTUEojJQEy3JIEblph6R1bHNeYoeAEpgWE7iOFvdCyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EsWRAA8Q9HOoQt7RhAJh5uHO13opYuN9jAoRseGF+ZuxdMpkaeQYhPlWRCId87x2n
	 oKIrhSYOXdIdh2W8e+ulQn/ZQrPhaiZe2h6SXzvfCLYLxcS5TMj9hFVUAfpRlVyPLQ
	 V4WVi2wvRp14nad4FJrk7AGPbQgb+8GFdWRGkzdHhod9UPNckPsDQ5tpS3gEu7y9oo
	 swQkKytAi8R1bIbAsnYxWtqto0/0mG7oECNCIZbMiVixK7bQqkpvLCOlE8BnMM1K0Z
	 mybd5BUFPCygTTglOV57IRyAbFzbz2zKHHodKvvR4dfeWG2DhXxdFXQHQHnoerXYjF
	 bnfAuVT8+km/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF8D1403D3;
	Mon, 30 Nov 2026 07:09:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CE9F349D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:09:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B67D3400AA
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:09:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8gMtAsdaI65l for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 07:09:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 22F3A40099
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=IDd4gat+
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 22F3A40099
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 07:09:46 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so6219672f8f.0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 23:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796022584; x=1796627384;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DTUEojJQEy3JIEblph6R1bHNeYoeAEpgWE7iOFvdCyM=;
 b=IDd4gat+6yscOYnshmkoKAo9u3kbfGa1wr0WMZd20p+gGU83/pWumd264x4TlfqNnB
 ltgEHy/YqezBXhAmLnkbRG6xP/OOOINCYqHc1kdwbBe5gbnQK+jYwEAJUeUbi/vqHD95
 pmQmrRi8ZR/7fQgD73sNf+5dnjc19V/cOyITavd7Ram0TUp3ApLnQyKQcRq5c0z9HT7c
 IrersxOVEqs3spAa/yU2nFwxno7k+TbdtgBKku1tV0BsrUcirJK/Ykep/+YVOWgB2JNA
 jv/lKE4tE77o6SkfWDBxBJIE9zaqnALRZMnwtzbmQz6ql+ZR/0Zw4uTLC20AVHGGHO+e
 VE5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796022584; x=1796627384;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DTUEojJQEy3JIEblph6R1bHNeYoeAEpgWE7iOFvdCyM=;
 b=ZI/aPnilnytDvB+tjs7ljU4LAQQlTgxqhkxgCB4zvyrSWt+QmG7JuKXSIaX0LaguzN
 X1i9kU3jAfftqAkAIchxQ7uBJaGiAIWMGzflKkEfxaV9QHwTQ6ODlParef/YGZxdKkXd
 VULbMCgWrBdFYUmOoRPnTcaahvQFn4sd+3tLCSfZ+3ZBd+pY1xIlPM83W+WFgu+MLbxF
 sz6qVbmPDS1K2KwEzsUK3xplv/YRxY2vxV7ha+MdGCld/zyyUxtkebt25NUpZxq48K72
 v2oSGm5C4Sbv7NnYgt533yn/UhKPDQO5fECrEpRk3i1EfHdqwsOos5T2Do/DG3KzsRrz
 3erw==
X-Forwarded-Encrypted: i=1;
 AL+hErGcjePUGJTB6rJZNsoSysZV97/vhCtq/7lD9BgVP0572Tx6jGFeFpu1xgDv1BsLgb+yPkgApFQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z89ui6ZDi615zzkMqeZLjcgzfGPq3M/yEXpdU0ZJs6x75kDzdqN
 YavtLMItIyKbenxF2X3/na0cFCWirczSb3O21fzzycRNmLe4qCVj4yNj
X-Gm-Gg: AZFdTZdrFrd56twlxsNDz1cufJ/T/a9QemJZuHbigLDUYUe8oOfSEhwHwc8jjNW8PWQ
 fmkUSd4Cl69AALTqBueAUDIQJ46VJV/Vt1dPBETAZnCVuA7RetsYspu891rw7Zb/gjknonEm3ew
 SGr21/+XW4HfnZRGiOYuL3cDjYZK7z71mTI/fBujCghmlEXWlKRHlqL/mgIJOyS2L2DKfFb9FNf
 D5oJoB0+6FA+PnWN9aOFbodHsVz/JRWARDK1o6oCJHZc2yDxAmCZ8uRApkxMhuFdhoUgqK5oIfQ
 JA4aqEeaio5cpwnFb6chxT9WAr6W+pmtrrAFhYBItYzWVTW7kXqNukqaLyesnm5bDmqCtuTFoZq
 ZWTuZ5B5iKtKApFUuGWBU8vHeSvZXl/xrNXGSdLf5IHjQEqdGT6sjZkPPNaNvmqAWrHMSkl6bxu
 k0FO2bkCXvaCHhh+wesZhl1uGL0Nkqwx83oMr7IQPn9Icdd3cWUkrAUZviEYGie0mITJyG+L68g
 VUDZHTjMns69k87cTJQ7oMkQnTmQ6+twZ5op+zwaxpySSQyT9sznTVCR8qupbCqKVecUT5B6Z1q
 j/2HSk0EAhM6Aa8Q60L8MtIlG7KaHV9g61U4hXCmRSfbow2C6bFXde523g==
X-Received: by 2002:a05:6000:240c:b0:4bf:2fa1:3c44 with SMTP id
 ffacd0b85a97d-4bf2fa13dd8mr20075128f8f.14.1796022584346; 
 Sun, 29 Nov 2026 23:09:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989e3sm64057358f8f.52.2026.11.29.23.09.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 23:09:43 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: Marek Vasut <marek.vasut@mailbox.org>,
 Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>, Lukasz Majewski <lukma@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 2/8] clk: imx: add a clock driver for the VF610
Date: Mon, 30 Nov 2026 08:09:42 +0100
Message-ID: <20261130070942.1469469-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130062520.110459-1-peng.fan@oss.nxp.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peng,

> Sort the header

They follow doc/develop/codingstyle.rst, as in clk-imx6q.c: the
top-level headers, then those in subdirectories, then the local one,
each group in alphabetical order. Did you mean one alphabetical list
across the groups, as in clk-imx95-blkctrl.c?

> Define a macro for 7, not use magic number.

Will do in v2.

> It should be fine for using below, same for all:

Will do in v2 for the calls that fit in 100 columns. On one line the
mux and PLL calls take up to 150 columns, so those stay wrapped.

Mehmet

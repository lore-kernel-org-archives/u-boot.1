Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2A7606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uunZGmSU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2HVszWv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A0CD405C9;
	Mon, 21 Dec 2026 20:34:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mu8B5lSFNWiI; Mon, 21 Dec 2026 20:34:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 897D6405AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797885287;
	b=nkrLzJniJmzdP04uUejykfleyOBtPozfoF4X2osd/t6+UFQ2G0QnATSQVVhL3nbHz971
	 WWWhV4V5TFkySHdIGfGkdAFKlsnN9ZhAyvojzXW5DJ5BGXU7oZzG8qSljH6QjX/AF/Msp
	 KRPvm0uMqjVT6oxa5YM1bUrXp+Mr6qSqqHYNqmTC8603509fkdFKSYBWh9jRKDmbBg6Mo
	 DF21Buw8tTNRfo51CyavhzEKth9tl79hF9kw8t+S9jrzdsrnPJsrxnzLfVxpS2IZS/4di
	 E/pAHeTY4LK7TVlPvqBlJHqUf7e9N8vWpRboFhEPrv+DZVdJVzV53o/2zthpVOrBMXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797885287;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:In-Reply-To:References:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=83jgOW+D41uzQJTMcmb6j+hcFlpVlne1ZS208fg4RBU=;
	b=GmwwtRNPPps6zciQuC+sIPlOG9Lz9/LWHokoVA2fwJgJr8u/BAcWLnd+aVxAQn9U9kCu
	 Octrh805J404g6/SW7kbf78FiP5coE27HcxhzTxeezf4WCItMRaHwlbP0hhnGZHizbgFR
	 irU5K4m0jlP1CG9HO5X0dW9RzwxnJqClvDyJ6HGjMcDGB+khL2REdga3Ztv77LbVJQPZg
	 KmDgz83XqaAyDLSh2DczKcc1KF6lKodnFvvPgYiQqe4vV4pJinVpoSTc5AIkvucnKtXzv
	 F8KFmnJ5mgVIA0nmpS2T2Spx7IYvK2K403s0ArzVjb8m8pvAI4nWHGjTJZX03ibinjg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797885287;
	bh=83jgOW+D41uzQJTMcmb6j+hcFlpVlne1ZS208fg4RBU=;
	h=From:In-Reply-To:References:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uunZGmSUGi9pI5Jr79h8DFW8fCwGAFp5YMsDDkaCxc6rniYOohx/MJ4DCHq6khEzm
	 2hTDVrLpw1ZCMtwzgB8fipAOzKvh030rFzYiG7iRldKlzEKlGLQ48rdKFPEYVna0Kv
	 MYHtPfZ9kM0nYDFum3Q4qmZVtcpXk3iTyXWyZSG2YNA9+AoxTSWUWc0JB+lKdodoMO
	 yMietuPdqMmlwBs23dd9KsSKDALbGGPtBXoZFe+qyT8+17qvkt1rco2Wnz1OmRm2ZO
	 bqjzDvwXmmKjsFf0FBUDTvBYYfKusxziT1ZDZ7VLTo4TYBQ/8nisxVTVtYb9GpAlKd
	 ysPPRPlrDAE/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 897D6405AB;
	Mon, 21 Dec 2026 20:34:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E30D6C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 20:06:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6F7A640173
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 20:06:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lcotr9GSMC4w for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 20:06:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D3DA5400E6
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:39::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:39::6;
 helo=mail-pj2-x06.google.com; envelope-from=foxredlabsdev@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=u2HVszWv
Received: from mail-pj2-x06.google.com (mail-pj2-x06.google.com
 [IPv6:2607:f8b0:4864:39::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D3DA5400E6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 20:06:33 +0000 (UTC)
Received: by mail-pj2-x06.google.com with SMTP id
 d9443c01a7336-2f5333128f7so642575ad.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 12:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797883593; x=1798488393;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=83jgOW+D41uzQJTMcmb6j+hcFlpVlne1ZS208fg4RBU=;
 b=u2HVszWvzNH3IPV4mbW7G/nvaCPC3ZVtFz4iA+RpzFDAyWnDiIV3Qe3J+cU3MHhqIy
 er7LCFTLv1aYqoLFfwCb6QIorGs3c4XZtAWNKGXFRakah6kgctSC11MjA2+TWTjFv+x1
 YZ+8TiJO+7exRYdIzxYKPzqGNz5qsaEBbAC/sVAmZeckQY+C8kotVkB/9yB7YZExpykh
 UY4d4wn/9L/j/1JYojOPg1v0oixjguqflV7FSjlmQ9iZBvrroBLm/weu6BqBUGqMwKlQ
 ZyUu6FHhTeh/arnOfYyc2OvDZBHVAMIx1+shJWer3GxJ/KWdZNBjewHCO/cgSUvZfW92
 o/QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797883593; x=1798488393;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=83jgOW+D41uzQJTMcmb6j+hcFlpVlne1ZS208fg4RBU=;
 b=MlXkq1yWhj5Yomrig2kI7+IrUGbC74LUGHD7EyyAWGfV0+yDhJ6clArXoNUjmN4wa1
 8UmvZyA9uX9IYCtGod/tZfNdyeAVeLbQwVsm5UdT48km7+S6QmSoqnrNuHyEVpKbJOKC
 JcCcM5IYxLK35rll8Ruv8GlxrJVlFtQGoZw2kB1L8+lwo8B/AarwJ7+MpoqOE+MdaQHv
 bKOxmzP+pcVgF9QQZ6p1PccIusDiXiHWKgB/LViuivVjcihekart/1xtoGPEDpdYiGvL
 e4LsVBz14Rcs/VxhOI3ZJf7BBSSomcEiTlmtqN2Yy+ujsUGB/N8qxFdNPoizISrRv92l
 lKlg==
X-Gm-Message-State: AB4q+uHrgI78TB9CHubxeZfjT8LlBpga9ovl5TDbPIA0rciYiNEHfh57
 d9yWPP8vFiO8C59/Jmcfo/i7gsbwK7gCFa0C2LRc7KBKs+caQ8nDzWCrhbf2yM5rhjHH5FCRrVq
 nzMlTkxsiXsNEuLpRqbSQZU0Lq+1uYtgvTLLGgPZp85Ee
X-Gm-Gg: AZFdTZfkyaQ88H81zq62oncdKTuXaYfMs8PY1ZcQJOCApPeHhWmBlT6Ty2F6p6rJfwI
 qDw0uHPgnQ8lH+nyBzWKPXixJqIjUz+y1cavtcmK25F/s17e2LmSYxY5LtmbIK73nYJBlchHQeg
 gJa9dTAPFH1JAqNS7c/3PvkBuKKgafehyvOTOmpWnKWVq53jkMU6nvTElR/y4fyI0F5D3PBuO5B
 Y6F4lugs130ZJY0MjkZhSHFBBatTNifomRNVTM3ECEOe0N/pm9qWruu2bgSDb0M5Zd3YD3Qyayi
 gnxe3egg0By/V/Xs+O294TuCskCnOQBpCaF0Cixgm/lkpsJQnHGkf6d0EwdnEnHnwjkpDujOS4y
 ajOMWgf3Y4r95AQGXuO1jYkl8KCSvuzFV/D+oNEhabDO7kCo9rPsPIjuR/3UUYS3hKvUl3LrV
X-Received: by 2002:a17:903:22c6:b0:2ed:38c0:332d with SMTP id
 d9443c01a7336-2f58ccac989mr70569075ad.23.1797883592201; Mon, 21 Dec 2026
 12:06:32 -0800 (PST)
Received: from 351556574780 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 12:06:31 -0800
From: Fox Red Labs <foxredlabsdev@gmail.com>
In-Reply-To: <20261217-scmi-base-procotol-fix-v1-1-359df588b220@ti.com>
References: <20261217-scmi-base-procotol-fix-v1-1-359df588b220@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:06:31 -0800
X-Gm-Features: Aa3M54qmL5WEgqpZ8wp8LtvfCDCqNtd7agHwtOwY4H7R8DuLtAebFXThJXgNNPg
Message-ID: <CAFbhTE3uJ7=WBJayc0zzQsHT8mEJW3on2_D1-7oOmd1SN19TJQ@mail.gmail.com>
Subject: Re: [PATCH -next] firmware: scmi: guard dev_read_u32() with
 dev_has_ofnode()
To: u-boot@lists.u-boot-project.org
Cc: Bryan Brattlof <bb@ti.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 21 Dec 2026 20:34:27 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026, Bryan Brattlof wrote:
> Let's fix this by first checking if the protocol's ofnode is valid so
> any protocol with an invalid ofnode uses the parent channel which is
> most likely what everyone wants.

Booted on a TMDS62LEVM (AM62L3 EVM) with this patch on next
(b93210ed5f) in place of v4 01/11 of the AM62L series, plus v4 02-08
and 11: SPL and U-Boot come up from SD, scmi-base.0, the clock
(protocol@14) and power-domain (protocol@11) devices probe in dm tree,
and "reset" brings the board back. I did not reproduce the crash
itself (my other build carried v4 01/11 instead), so this only says
the board boots fine with the patch.

Tested-by: Fox Red Labs <foxredlabsdev@gmail.com> # TMDS62LEVM

-- 
Fox Red Labs
(TI employee, posting as a hobbyist. Not an official TI answer.)

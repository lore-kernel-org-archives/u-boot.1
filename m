Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149C1606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 12:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qtxT16lL;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=KNiH01+S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E6F9606C7;
	Wed, 30 Dec 2026 12:47:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c36rbPzlg2Ry; Wed, 30 Dec 2026 12:47:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9B475606B9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634822;
	b=hfaLIWrBUTcqFYJPisqvZau0iioCjGiIhk8dEbdFrO0FHpN/klalmiKyYdHpAy3ThSNg
	 QN4S+XRNN4bgxZJGYf5nt1e+5QfO/2dPfOqA8gLj+64U1cAbL/gKBPX99ygly4zTiOkyw
	 1+GrxwTIouuEHkwE+frQn7ahmsNt+WiTlEeP03lnbkCQW90yePYE706zWQWnLtfKBy4BZ
	 MAm2NTDRScVb7AEygZYPtzUq91Wf5I6KMgmqxdJwR7fcDUpA38b42mIYJe10DHKenRjit
	 jCvEYVt0WOJ/SgTDmx7kR2OoiC4RlabQoGZKfthu1Oy0F8LzRjQ8hBwaAGc824VxDEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634822;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QTfx4dwSgcAkM6ZJwlyye+/YwYQiwdqbyVvnNYkewr4=;
	b=KQE90QyR45eQd/V30se7G+51+JFSkpmj09WpnMe0Cvgvw4R86TkxlcWxePgoa+PMMcVO
	 aiSTYKdP3tdOtbKWDOCaOrL9XCU3Pg+meKbOzIKY12hmvahI/yAKETve6GW3MiwfgpZBF
	 pWPyAy0S4SlkGhFKeSgUBAVh3EBh2DWL1L1s2RQqXAskbYI+Rcwuvsib8yh92s2Y90POn
	 FLfP+SqFbH3/2C+pzINh1zTrRLBzvz/7jn03fAyFExdvL6wB7niwOs7sU0dzN6qe3xoPs
	 3IxdDvYsdCFT2KdTRjuGDCj5iH3YNHPo3yrs+9Uw76e4kwd9ynZbuTshI3JUXapVImw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798634822;
	bh=QTfx4dwSgcAkM6ZJwlyye+/YwYQiwdqbyVvnNYkewr4=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qtxT16lL7DH1dj+C9Xp8l9taswPWlwl6v47CQrJ12gyqm4fU7K7vGY0/RG4zzrVBV
	 tMVGLvzzAw2XMQgR97AYaToMEapgy7eDHrsfC/dnE4HiWUmSC/Cr8Hr30NtDRYo0Yx
	 IeKxIZJpeNQ49dUKGHYyXDAcEmnOWAzzA9XVT3jH0FRwHPTN92myHIziEu/qgiLRo4
	 E5Ze7KKIpLH8Uw+veCD5ptMmoyUb+NxUHBuPzGZ03EBHAZOx+3uWbQ9FmaJCcERD1G
	 ue6+46MZYk9eWTbSr6U5sRc8GKSNlXYs2cHvDmp0l1LHrGFQzih/P0iCAU/3AHIsgh
	 IZQBBihVE4glA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B475606B9;
	Wed, 30 Dec 2026 12:47:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F37AED3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:47:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D95BF4052F
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:47:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1uhwspGIL-3A for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 12:47:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EFCB4404F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.am81sp9uzbamek2=mquyrmb03r7r=k0m8vcyoiajelf@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=KNiH01+S
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EFCB4404F5
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798634816; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=QTfx4dwSgcAkM6ZJwlyye+/YwYQiwdqbyVvnNYkewr4=;
 b=KNiH01+SZTTyOith/ytrlKKVWQk5DtHX2OZSBzsZloUuu3alm4KaxSSbVWOCGP/1iODx6
 qSlUXlTrnOI6nEjiXvmO7/AxCFPTAJFTUa0gzW/TZUyaoUc3VnB9hPDfTfjhlHoFn8A2Tz8
 8cszMfptXBZJCGOVHGzgYNWt6npYYgsSMf6N8zc4R4kbkItSUy/arJEblqj1zJSZEWNV7Yc
 IFlBMTWQWaaALNZLUdr2Ti7Hvgu3NEk/AxYfk92j2NZd8jj9WcT5gJqxGvTF80zLF7Ehk+A
 Nz/9Rej1sAQ8bQmkAY3GRi4rZaDJKMt3oCi5arW7r6FXQaU6P/UxtDNFi8WA==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xit4w-FnQW0hPwvWm-2EIl; Wed, 30 Dec 2026 12:46:54 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 18:16:49 +0530
Message-Id: <DNY2TSHSH24Z.1HU8UO42ES0R5@vominov.com>
Cc: =?utf-8?q?Yal=C3=A7=C4=B1n_Can?= <ylcncn@gmail.com>
Subject: Re: [PATCH] arm: Drop no-thumb-interwork flag
From: "Anshul Dalal" <anshul@vominov.com>
To: "Tom Rini" <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261227235002.3109350-1-trini@konsulko.com>
In-Reply-To: <20261227235002.3109350-1-trini@konsulko.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sSqxGZhmGH
X-smtpcorp-track: Hrj-A9inEWmM.40-4UwBvVJyB.NpQAkAtkUq1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 28, 2026 at 5:20 AM IST, Tom Rini wrote:
> Looking at the Linux kernel commit 22905a24306c ("ARM: 8766/1: drop
> no-thumb-interwork in EABI mode") and then at our own history, this is a
> place where we copied what the Linux kernel had been doing for ages, and
> had not updated when they fixed something. This in turn lead to problems
> building with clang ourselves in some cases. Drop the flag here as well.
>
> Reported-by: Yal=C3=A7=C4=B1n Can <ylcncn@gmail.com>
> Signed-off-by: Tom Rini <trini@konsulko.com>

I had encountered a similar issue with our makefiles before with
'-Wno-maybe-uninitialized' on clang. Will send a patch later.

Anyways, this fix looks good to me.

Reviewed-By: Anshul Dalal <anshul@vominov.com>

> ---
>  arch/arm/config.mk | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/arch/arm/config.mk b/arch/arm/config.mk
> index 6bbc7df3e5eb..b73d87e15f43 100644
> --- a/arch/arm/config.mk
> +++ b/arch/arm/config.mk
> @@ -47,11 +47,9 @@ AFLAGS_IMPLICIT_IT	:=3D $(call as-option,-Wa$(comma)-m=
implicit-it=3Dalways)
>  PF_CPPFLAGS_ARM		:=3D $(AFLAGS_IMPLICIT_IT) \
>  			$(call cc-option, -mthumb -mthumb-interwork,\
>  			$(call cc-option,-marm,)\
> -			$(call cc-option,-mno-thumb-interwork,)\
>  		)
>  else ifneq ($(CONFIG_ARM64),y)
> -PF_CPPFLAGS_ARM :=3D $(call cc-option,-marm,) \
> -		$(call cc-option,-mno-thumb-interwork,)
> +PF_CPPFLAGS_ARM :=3D $(call cc-option,-marm,)
>  endif
> =20
>  # Only test once



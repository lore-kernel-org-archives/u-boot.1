Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376B3606A68E
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r3MwTir0;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=IoqjkGWy;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=WB/T8luQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C2CF606BF;
	Tue, 29 Dec 2026 19:05:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6LGSJcKy0L07; Tue, 29 Dec 2026 19:05:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C4B04606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798571150;
	b=DZH0ZCLXlTyD5CxR9KmZwaR0Ls/dBq2MVYTH6TW4p2gfFgSN/x9uzOitIyGoTGWJi6Dk
	 1IB1jr48/Jgo+BeforDPGpXfF5HuZGv4lY+/1hI8zsV5aXFV6SWtEVPc14rNrnxq7ndmB
	 InmNQO9fLFplbYmX3R2ylFSyMO0OSh2V9xgsGP5hKc9HpkBo4BjhPX3TioqZFWF2UfwAN
	 kNbFPzCvwFmf5H5SdMglIfnmgogCt14kzMXKe6HxMSEP7xaePCiXzz+rKaJ4y+Zr5DVuY
	 bkYTMiqPRnYf6S6JELgWgK3GKgorm675dJ6pcw9bRusEVPm2yEQ0Vzfita/DwlDq/QA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798571150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Received:List-Unsubscribe-Post:
	 Message-id:Date:MIME-version:User-Agent:Subject:To:Cc:References:
	 Content-language:From:In-reply-to:Content-type:
	 Content-transfer-encoding:Reporting-Meta:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=w2CD65Kz2aH7OFAgLP/rMVvIZ9ZvC/UuQNj1z5a7sao=;
	b=LEMNjOqo4gZYLgZgD7XSlRIgHq2vFCOuRRblVh/pMed2589y1xdIjX9E8Uwfy/iYoeow
	 aFXdHh/gMPvQXMMqSYWBMZvhW+vGCpa6zA99GKMKRmh44iMj0GdYo6egUEtl+ef8dJUbO
	 ZfwduQBwjkA2t4Ce17tFHEWwT47laVLmQf6t81ff+ba2ZKUIt/v/EsZ7bn5rLfF7ltzJz
	 O98cH+hAQwuLkMkpFWca8DClFly3rzMPb5e0g2ALMI7v7DMVu9g0DhZ4RxDcBFZEivmDb
	 YY+039npjCfEtEmDzjPOPcHe5vYiRRdJ5DyeLXHpXJEjA9vjsZT+M6OLg0ijibWHP3g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798571149;
	bh=w2CD65Kz2aH7OFAgLP/rMVvIZ9ZvC/UuQNj1z5a7sao=;
	h=Date:Subject:To:Cc:References:From:In-reply-to:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r3MwTir0XQv98SsOQALiU71OLVXNNlwHZ3r+SSFxRD0U03NucnBTuMkfUho9g2DNX
	 S6LelADoxlZ7JgJovLQktnzpMrTfHTVc7KV2RcfmVTUExKU3Q3juELi0dBMcBlMoKw
	 9XQYkbzwPHGAry6dKO388gCRxJKIpQRSnPJnSuQe5rTRklpV9+DNx3XUDSXlmpCMeU
	 RG9kif8iTrk/SXqtOMvFzLikH0sKb36Cf6pm+Mk9OVjSJgrSBIEuLS6eyEhRymHG0v
	 8TjmEcURCcgA7iKNVkwwxgZDFO3dhTQ6RgJ0zB37UGwTSiIkmGuCUA0iPWUvCxrVPK
	 MRjYckmvxa0iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4B04606A2;
	Tue, 29 Dec 2026 19:05:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C50C9D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:05:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5EE834030F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:05:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AbdpSkqZW8jI for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:05:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E365E402E9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=155.248.140.126
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=155.248.140.126;
 helo=aee248adj126.mad1.oracleemaildelivery.com;
 envelope-from=bounces+u-boot=lists.u-boot-project.org@mad1.rp.oracleemaildelivery.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=alegon.dev
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev
 header.a=rsa-sha256 header.s=mail header.b=IoqjkGWy; 
 dkim=pass (2048-bit key,
 unprotected) header.d=mad1.rp.oracleemaildelivery.com
 header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256
 header.s=prod-mad-20220811 header.b=WB/T8luQ
Received: from aee248adj126.mad1.oracleemaildelivery.com
 (aee248adj126.mad1.oracleemaildelivery.com [155.248.140.126])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E365E402E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=mail; d=alegon.dev;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=w2CD65Kz2aH7OFAgLP/rMVvIZ9ZvC/UuQNj1z5a7sao=;
 b=IoqjkGWy8L8OfYbXx2PF2M6/RGSrywxIP/c+8HSJmA0ldxMElMIRFSNpVk3H6p0cfEf8c35ifPc7
 WoMuYFWajHjkp0/3yIz6EcbXZltvrYpmfJfsyRGimFNw2xRMdNhGAXkQyMW/CD42uSYvLPdQWqTe
 7ykZAzz03ZcGIXhPQDyW4qHpU7KIeqpNJmpdC7Zsj32IU/EQNax3UT70aWFivXKoBcRjLLEC2ewb
 Ua3i9TqIBhHzU7zDYfQ3O2H8rlXy9wrs6EJ4UXjHH58mqU+dl58P7R8SwQOY0ngyjzEN39aiOutu
 EiPJF+LstAH3lDyJLJQ39onlkLNO2gGOuyes1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=prod-mad-20220811;
 d=mad1.rp.oracleemaildelivery.com;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=w2CD65Kz2aH7OFAgLP/rMVvIZ9ZvC/UuQNj1z5a7sao=;
 b=WB/T8luQ61qN/Ui31I4rbKx9QxXV8ibpwAPrIR3bq+s3qfzIffwKE5P1xkD7aRnjKDE1VzmesSrg
 fAZqaWSiTTKIJlpRJo/GeJggntJzUqWQ3ya5l91r0yCN7n4FznEwpKMfnHaZd4GrHvay/nBsWjpr
 FA+/+iI/GyAgM+Jj9I/rfsEi3jjJ7e0I+muIk/Bs4hUVnszX12lXP4MwGAMY4eNPdKD6Wb4AwIPv
 VoOGtbfCyxJQmO172I7/lkJkkgzfR5WUYA9i5WHmjDuFF6steoagEJFAJ27UCQ5rUEOWdvrbbU6K
 6GJxwNcCiL2oNa+UbCdE7uaA7kjZtdwYMGpDoQ==
Received: by omta-ad1-fd2-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com
 (Oracle Communications Messaging Server 8.1.0.1.20261204 64bit (built Dec  4
 2026)) with ESMTPS id
 <0TQT1CAPKMDJRCD0@omta-ad1-fd2-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com>
 for
 u-boot@lists.u-boot-project.org; Tue, 29 Dec 2026 19:05:43 +0000 (GMT)
List-Unsubscribe-Post: List-Unsubscribe=One-Click
Message-id: <9075de38-6de7-456a-8b0f-f36d6eb64f87@alegon.dev>
Date: Tue, 29 Dec 2026 20:05:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] drivers: rng: add generic Jitterentropy RNG driver
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Sughosh Ganu <sughosh.ganu@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20261229180504.3182337-1-me@alegon.dev>
 <20261229182128.GS7757@bill-the-cat>
Content-language: en-US, es-ES
From: =?UTF-8?Q?Alejandro_Gonz=C3=A1lez?= <me@alegon.dev>
In-reply-to: <20261229182128.GS7757@bill-the-cat>
Content-type: text/plain; charset=UTF-8
Content-transfer-encoding: 8bit
Reporting-Meta: AAHglszwlhcB1fdDkqKEn4dwpidp3DXAJyoBSbr2PyW1Z4w/oRXhzp7D9nSK/I55
 yCIrJhxs4vhCJi2G3edk6YVeZgAhYjXOb5smIYESJ7k3BJI6JlxczsVRt7H+Tl7u
 NYvnMwZv4f4FZ50mEotD/lfMVEay0BetHBlmWZnJSjd+f4oQfOttxafHVm6bDJRD
 JuD6nCRMHpO/hOF0SYhdmz32+gXy3wodfAUj5el4Y1SWWYTFDVJJBdqMeiR6gzv9
 Gljoyqbk74n60/w7ikA1JG2iO2hwraYF5nMBC6amZxz0WFJGc3Y26DS5hmkKFyZi
 Ve92K3N+mA2cvaE2VI0lGdFvE/BxYJxOIcdRD8ICSPuXQx4IWRELHt/AnhyzzXcq
 jeOp06Jv2zzEeiyheLjfn2Tu5ueteQ5u2KncwRVcv651OQ/MrXIi8cbTIT/pag==
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

El 29/12/26 a las 19:21, Tom Rini escribió:
> Conceptually, this is interesting. And I think the next iteration of it
> should follow the model of how it was integrated in the linux kernel, as
> what appears to be about 900 lines of a single file, rather than as a
> subtree. This is how we handle things like lzma and that's working well.
> The subtree approach only makes sense for large areas of code, like
> lwIP. Thanks.

Thank you for your feedback!

I appreciate that you found the patch conceptually interesting. I have
too considered integrating the Jitterentropy library without resorting
to Git subtrees, but I was not sure how that would be received when
considering the tradeoffs of the several approaches, so your judgement
call about which way you would go with is useful.

I will hold off sending another iteration of this patch for now, to give
people time to share their thoughts about this and other aspects of the
patch.

All the best,
Alejandro


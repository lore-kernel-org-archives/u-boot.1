Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1485606A335
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d2xeUuea;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zX7pLeKk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8489F808C8;
	Fri,  4 Dec 2026 10:03:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z4cuGFQwKz55; Fri,  4 Dec 2026 10:03:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46CAC80D3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796378595;
	b=Gcd+9pome4q9gzJTATnN/nHPgvbd+PvmP1kVQJepypNxRx1DhR4n8iJGca7JSJCrkBMV
	 6xDNysOu8vIIQimmroNIyieggOsXsICiNScDVz7B8WqRhcQnQIiaA9JB0IGBgGhYr8w7x
	 cAdzuEpriSggKkbBxHUKvzqJIgEAUGJIt50w1p89e2HSifF4/d1nv1WGRwhq54MEB1QKG
	 ss0LQzwkklsUmzQrh9kj3KeXWik+Hi+/Y5jk4rCS8PisRo0ySgWg6CZ3eeAJwPexxtFQq
	 1NBARg13a7fDHu0bIkYASuZT97P8xMWGhTf0CgflWw6wdS6up7NycH+ymmigJrmKsGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796378595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oVyodYFLKCaiNSasyWUlxn79FmBSqgk5AHl7qZOzaKQ=;
	b=q+2Wpva/fz2/MkiiVJBh3JydQa1pHd5vniiPVpcZsTwxRK4EN8yuKFwRGFEwW2DVjBPB
	 /rYA6zPD/YfFk0qiBOnsYA4QxuGzMHHg9s7POfbgWYsrfeRN++xSIw8ADV4NUL1ff17ml
	 sBjhZtH+Xyz7ecC7G9Lh1KV7I2LsHud5506pf/gRSdeuUJxY0DixS/+vT0wl5O5TFi4bi
	 5EgAEkvizxLQ6+rc4WwGG8jkX0QYdiXhQXxhNhLG5IOzeZGx6ZF9LXSIz1DGDVyoGkvqA
	 7bCBDS9+SSf6v7j5TniNLhNNgYrr5ORVcjglPLHhd+h/x/W2LZqqDBMj2BWToOyiYUA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796378595;
	bh=oVyodYFLKCaiNSasyWUlxn79FmBSqgk5AHl7qZOzaKQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d2xeUueahwgLxhj7nvTQirovYh9TaV0paAWqAa1BccYFraVYUSFiaP0PBBt7m9Yxn
	 6PFo3XEQFvruM8p6HBr79+Lm32uIVlZ9pgPmSb8/idrgRSS8xqWFVtPxNxzkwW1IpQ
	 Ue0Fn9OozS4kcgjCmRbb91pptP+GyjymnPGGUiixiLt3Gd628HrM0PFWfRNY/0zmsf
	 mqeIHdnrMITWccdFo6jWNXg7vDwSIx014COahEYEHOuTsjl+f9s3KV+LMcOa/9yE+U
	 BSaJA0jiR/y8mw+e/aAnS8NnfBPqN3UmgLam2mtJeD7CipfpPAuBdz8R6sZ2q95LYP
	 kkbHhA3SPHbHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46CAC80D3D;
	Fri,  4 Dec 2026 10:03:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BEE162FF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:03:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B093F40BE2
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:03:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dFK79oZl121m for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 82DA640BD9
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=kory.maincent@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=zX7pLeKk
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 82DA640BD9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:03:10 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4F39C1A1948
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:03:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 25B52603C4;
 Fri,  4 Dec 2026 10:03:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4051911EA0951; Fri, 04 Dec 2026 11:03:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796378587; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=oVyodYFLKCaiNSasyWUlxn79FmBSqgk5AHl7qZOzaKQ=;
 b=zX7pLeKkqznGyFYAq6xA50h4TsHaQGhKjM2Q5d7Xb5NVH+c/Zub4W5USx+RoFKsSwslxzu
 MR9vBMNd930tE895bJeNFmFxfqRuU/z5GnDQcBCIMx+qwx0imzDpe/ohPVeA2j/HD75LDV
 I7DuYwbNCAA2emPxRXbpm2UagsrIT5nRhtI/PyNoYzruaDvu5HNEzH8ES/9Qe40G1KLC4V
 R1rwFmzmgI3Jd7HC2J6HWfKuz3Aw0Hm1QddWHso/C7hwEuJxmnM4gpiDbQyLdRLXZw0mfF
 dYRPOek8+VRZscIV/EmZqC4YhuXxzKdbH4fJC8P2rAXDe0f3jjwMtjBX3Lve5A==
Message-ID: <8714879b-1d95-4ba5-ac8b-6e2e3cc82a42@bootlin.com>
Date: Fri, 4 Dec 2026 11:03:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] fwu: v2: reject undersized metadata
To: Jaeyeong Lee <lee@jaeyeong.cc>, Sughosh Ganu <sughosh.ganu@arm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
References: <179068612070.290852.2536897028462322324@proton.me>
 <179579209485.3201180.14759543002169998771.u-boot@jaeyeong.cc>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179579209485.3201180.14759543002169998771.u-boot@jaeyeong.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/26 16:08, Jaeyeong Lee wrote:
> The v2 metadata_size field controls the allocation and read size for the
> metadata copies. Later code accesses the firmware-store descriptor and
> copies the complete configured image-entry array without first checking
> that the declared size contains those objects.
> 
> Reject a mandatory header whose metadata_size is smaller than the
> top-level header plus the configured firmware-store descriptor. Perform
> the check before allocating or reading the complete copies so a short,
> CRC-valid metadata object cannot cause out-of-bounds accesses.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com


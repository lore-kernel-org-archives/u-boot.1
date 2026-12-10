Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7380606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZZlflhOQ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mbH64bF/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D69C80D36;
	Thu, 10 Dec 2026 09:47:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bHXsC7Uvxg8I; Thu, 10 Dec 2026 09:47:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D4B2780CF1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796896069;
	b=imOSe2ydLU9lWExSAHj48jVjmLF9L3t7UDbhi1eTSrDjRDS1FUn8YZJ7gRh+xZE3vjyD
	 1bvzkJnXMZsLnyHwHj9s6ggE+jAyr/vKTaKR572RH5W5aorCDz8ra2woPTrWB9alg0V/v
	 uMgIgVBqbiOcbcDUD8j0dECNjqMsj/3HowVLveWPCi/y9jPCTyC4wwUUoaXxTbq13LSTi
	 pt+5xL9olT211e/uzaKq/KDtkJglW/Hw0OqgTB197aMi5W33uICZLNUHVtdFTaSW1bLyo
	 hrPj+K1VqMUI0FwxcjikJhhxxDUPo8gNeUv2dm26Yx0j5iK1jalOZdNcCgSG8GNGiAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796896069;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HzHtob9/CxsPSpTFagG263WEE52GMWDUaKNtsRjOxMA=;
	b=pesUapjgGuSBeqVCG16Ayl/C+YJceTW/p1ywEnuw9XM6B9vCY7uUDY5im+Z5JGllIBbq
	 X8PhNOvxRFz3plptyEFIbLOzQBDMtSb3klgGdQ7aG75gpU+S74JLWmA4tEQe9EeFOyjbf
	 wZ81S6SV2U7qduChD3vqy6QFajUt9p9at1Pd73tSOmajWTq+AuObwUMwNKjC2nQDmlVNL
	 X+3kx3FyZGdvhsEtLDJJW3jUmgxwmTVB/7lJ7yopAczkY4qqRmQazYWbRxupWYNGZeHYu
	 vlKCqV4iCuB05wYyn8JPRm2CIPNDws9SN1n9Gw0fxo/gJVNM6hPUFM+T0dZnopB5IwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796896069;
	bh=HzHtob9/CxsPSpTFagG263WEE52GMWDUaKNtsRjOxMA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZZlflhOQX0outLyYA9DxgayhNXHujfxWFsDt7BZWQEp+Wk7DnNTdE3GlNZavY206J
	 hxMD/aDKKxenoI802TJuoQQTLgbsLqVZ92RjohKpMtPoY2pHFSKpfQze/0OPqSWtvo
	 01HtwHmmgGzbv1tz0YGSzSyopEM3hRmMt13qTDQ7PVSQU5sUFlDJfltrRA91bR7CHB
	 LwJrGToXJUdBCP5mdzGudJ2FZKuLoE2b96892Q1O4jq3SnNsMeBls3yl6a1GigNnZm
	 Jwa4492Ctr4i1pffrwyzdlXKWQ3CAKl4NtrhHYbKfb0iAGD2/PVCYrXA4Wjq6N5757
	 H77c6AEyxjUPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4B2780CF1;
	Thu, 10 Dec 2026 09:47:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A5EC036A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:47:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 97481400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:47:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ix6AnFTuXTYk for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:47:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1A1CA40071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=kory.maincent@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=mbH64bF/
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1A1CA40071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:47:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9726BC08CB7
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:47:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 25B95604ED;
 Thu, 10 Dec 2026 09:47:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E192611ED1E07; Thu, 10 Dec 2026 10:47:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796896060; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=HzHtob9/CxsPSpTFagG263WEE52GMWDUaKNtsRjOxMA=;
 b=mbH64bF/n+Hxn4I97ceXpa+h8QV1EP3pf1d0uJov4wvfk11nVt/TxVOwnRW5FjVjnVgbIo
 PpbqE0PJTUMky/5dXjTWYLLC3SvIANjN1TQSPMe+C0YAQpXyOeZOkcpGO6hjGYfmF79vKY
 3N9IPmaH58HBMpbJIkqIIgs7lxn/9XNBHHyv6JHZ9F4YkLC9+wHKHM9DWS1cLAayNwV4Cn
 ERWZFyxWWiU6Gc5zSPkr2J5Z1QZVCK+GDHshUepKtTD8m1AdOiOGwiUmwSaEy3gaHeUYr4
 5nb5xahqfShle5de0N9i9RWJT9y3h61ZyWOi59htn1e7rdNcPqvuR6heGPAv4w==
Message-ID: <90064464-6e66-421e-ab43-cbca1d4d6fda@bootlin.com>
Date: Thu, 10 Dec 2026 10:47:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH 1/2] tools: fwumdata: Reject short metadata writes
To: Arturo Buzarra <arturo.buzarra@digi.com>, u-boot@lists.u-boot-project.org
Cc: sughosh.ganu@arm.com
References: <20261209225438.48744-1-arturo.buzarra@digi.com>
 <20261209225438.48744-2-arturo.buzarra@digi.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261209225438.48744-2-arturo.buzarra@digi.com>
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



On 12/9/26 23:54, Arturo Buzarra wrote:
> A positive short write currently reports success and may leave an
> incomplete metadata copy. Return -EIO in that case and preserve errno
> when write() fails.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com


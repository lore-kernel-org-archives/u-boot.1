Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E82606A338
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qNobzWiq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E8B80822E2;
	Fri, 18 Dec 2026 13:27:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yCWe2uNh9eoO; Fri, 18 Dec 2026 13:27:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4C7D98212F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600475;
	b=m/bgVvgYt6KHC0mgqDLbeTfplUN3feNCrnZxu7TOZz05hEgfXP5+Q7G0Eeat+TaQiMxe
	 1l2+LIAvUQPAJulvBS9i9xtOik61dmBG/lq0dtya8zyRa1vWg+Rh3KRs6AWVui4k/c8rq
	 s6tnEHBXxWbw3OF3L4lSyRbxv2M1xHLBJ9RmLS7vEg3NbL6+ZmSWSV4Qhh2XWGcSiqLXA
	 FJPyjAwXSd7yUb3Bz2xsRDR/17adq7d6TZ3el5hkKXZSYoshhIJaRuMheOurQicLw/tvW
	 SXJJYJ14scvO3wGL7p3SdECrm5b3bsR8OQEjzojF/6QaBpHQQJSlISJ4yG1Y6yjI0QQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600475;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Authenticated-Id:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rUG5jX8GCty0VGR8uQAWVuG8mBWGqBZXICV4COomvMU=;
	b=ab2IlaTiklgotE1bxjeM9YJCpTI3BsQTUfMs0SPohbH/6277BXJtrXiZ93v0w7OLwHpu
	 lCz9GmyXeUKAvvOfLpzUvGiVUg6UQHJVcHZZBzgIGFFqnWMnZXxRKezwureIS+Mm5vFa4
	 SCYSLtNx9dQYF+YgTeT6wmJnXquegjDt2Iw9mFcXJ0o/uwVe5Q8PQ8dso3FvotdDclsuX
	 l6wPuRuctKmJ/v2lV5oeII+OBdT+TO4lpcWEbTAzHY6v/zUdZ99nufZFPVDIqk1wCCE0i
	 hZsahuXTA9J4zL0/9yXTLyDjjUZw+5YjO94wvSEzVqZI2jZvBcxwnZQ8vdmR5mdqoBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797600475;
	bh=rUG5jX8GCty0VGR8uQAWVuG8mBWGqBZXICV4COomvMU=;
	h=Date:Subject:To:Cc:References:In-Reply-To:From:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qNobzWiqU2mJAFOZnICxgywkqGu20ShUq9wzStwdLEnIc9PvzljYEynQ46PXxwPxW
	 fc/6rP/dVR1W2HSo2kC3SX4Ibqu7wJyvdGvcdEh4llqcbX0uS+X8yfAyhISyhjhrCb
	 FPsJ2Qo1F6Si+hcFhdBR5rBcFasfZCr6QLNuVU6J4F7gH1cURLimGMxamvJUngBNJx
	 GigFL/KjJHYcWo+xwXAEx4n/nVhu+e7bQijZlYXOldC0ZqvD1NeBxuXqALQJtMztpU
	 z3JaSiKk/vwZm/Fd1pXQBXdaRyVIGGhA0JlIOA4/kHSxLknQdXCikzpW0hsmM9qzOJ
	 zEzf3aMNBUgsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C7D98212F;
	Fri, 18 Dec 2026 13:27:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 98A961BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:31:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8A540402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:31:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S-Imhhn9MoKs for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:31:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8AA594008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=213.239.133.39
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.239.133.39;
 helo=mail-e618.seohost-mail.eu; envelope-from=piotr@kubik.pl;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kubik.pl
Received: from mail-e618.seohost-mail.eu (mail-e618.seohost-mail.eu
 [213.239.133.39])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8AA594008F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:31:17 +0000 (UTC)
Received: from static-46-238-236-132.awacom.net ([46.238.236.132]
 helo=[192.168.8.166]) by h84.seohost.pl with esmtpa (Exim 4.99.5)
 (envelope-from <piotr@kubik.pl>) id 1xeUJ1-0000000G3r8-1CCd;
 Fri, 18 Dec 2026 10:31:15 +0100
Message-ID: <173ee7a9-2da0-4b88-8316-d07a751d54dd@kubik.pl>
Date: Fri, 18 Dec 2026 10:31:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] cmd: pstore: decompress compressed dump records
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Aristo Chen <aristo.chen@canonical.com>
References: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
Content-Language: en-US
In-Reply-To: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
From: Piotr Kubik <piotr@kubik.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: piotr@kubik.pl
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:27:52 +0000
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

I missed that Aristo sent a series for the same feature two weeks
before mine:

https://lists.u-boot-project.org/pipermail/u-boot/2026-November/642330.html

It does the same as my patch 2/2 and also fixes the names of the files
that pstore save writes, so please drop my patch 2/2. I will send my
comments on Aristo's patch 3/4 in that thread.

Patch 1/2 (the gunzip()/zunzip() comments in gzip.h) does not depend on
patch 2/2 and applies on its own. Aristo's patch also uses *lenp as the
length of the output, which is what that patch documents.

Sorry for the noise.

/Piotr

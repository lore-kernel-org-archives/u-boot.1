Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACE0606A330
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M/QBANFN;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=K+EM9kNj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64C0B608A2;
	Tue,  8 Dec 2026 15:24:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IV0Bx2bMJQMg; Tue,  8 Dec 2026 15:24:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B624606CF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796743491;
	b=fLlnJofL5SKLNFZKnekUU/tuQ4HWeI0AD8x2DLdMcXOubRAyjRgRYGW7C02pc5XkO6b8
	 HCCdnk/mFAcms56TICWSFecmuh+oo4osTGr5r+NzXwLtTFNie3dqLDvRr7b0E9cnTcOrh
	 WQYztA+u0DpOlZ4e2aX2UBUfDW6U0bdSBPL/fE46qwO1V0rAL1DBZHq6eiyJra+N6zgKg
	 mJAveCNrgGrVGz8/T3Ug4hpOulT/s57SCL+Wy38jqZGSJHoSEDx6IpoduFVgdBlSerEmR
	 99LLgLFBRYIrECJOmbMJpw3sx5pjZnTzPMhvSLEYI6oqcoaJ56NWrsAS5ElC0lAVsBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743491;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+7bwG+9bbadGBvBE3Yc2+qhiY9ws+FNgOBlyaObgBkM=;
	b=X6DBgKYXLAUICMIN6YOcLswpIUKttvCFsC2TKMOd9nVdylA9y/uB4nZeN9iQMTcZlr/A
	 YMeCkKiEkCwqWhL56RssG95P5GToT/mvmUEdZ/CW23ZmXjCMB3lttq3wigGGFJbPv0J6a
	 +qMNYlFfLBClHcLKx5Ysh0OYYxbbbmUsuEwPaTfv2Wnwu/ayc/+oNZ/uUkkB+F+/VIvY2
	 LrB/goQqv2O6VKlzlbUHG/WzkhEQyBEJ2s7x2FS9WjbRzRffSzECYZrPSnMy554PgB8Ge
	 xz/YuZ5KMtvQTfrLv6lrBSTHjqDd864YshjG6BrR1+dhIEBkwiCgf4KLYQjUV3/FPqg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796743491;
	bh=+7bwG+9bbadGBvBE3Yc2+qhiY9ws+FNgOBlyaObgBkM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M/QBANFN4s4JO/lk3w56qg6e8v9NbMpjzazK/4nhizeJ1ODD+xNlcZuwl7X4B7tNw
	 vpU+ERGgRy3rCaG/1h0Ujf8BtaUZs8Tb/uEX+RQ4OzDW2QfW/jpxbeVVoStNl6FCz0
	 +sgn/XBnga0SyvS8gtHTRSHB0+EHIYQTCtBl22Ur8Sjq6nWhrer4rKuBo3hZ2lEjoe
	 0jrDMiR9FYof9ETcyLRnIZd3oABqDW8YgxB7i77L7hIE4rNPXa10u/yjHoX6QJsoYl
	 QYHY0TD4TWsppX4C7luToAt5SnM/QXuq8Q8CZrLhvFSjr5eJ2y65gSxTsWiGAj+PPY
	 Wg3qu4C1ty+/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B624606CF;
	Tue,  8 Dec 2026 15:24:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E3E96325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:24:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D5E96401CD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:24:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SsK7Gfe6lhc8 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:24:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0A496400A9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=richard.genoud@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=K+EM9kNj
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0A496400A9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:24:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8E06EC08C98;
 Tue,  8 Dec 2026 15:24:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DE3AB60259;
 Tue,  8 Dec 2026 15:24:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4A50A11EA1633; Tue, 08 Dec 2026 16:24:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796743481; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=+7bwG+9bbadGBvBE3Yc2+qhiY9ws+FNgOBlyaObgBkM=;
 b=K+EM9kNjBEUcpIS2Nm8yUhAqGGMemOG5713f8gdQLe5o0Fk+zBVoI3xxWoC50/QhpFF11m
 pTy9AB+tZYWyRMjDq1iY6TlqG+Fict/zeqNsdIg50ZZXVwGtN3j07N16ozT13ptJZXJag5
 EsJnsxSNOHA5kX+zVjrahlWSEqscIflVcEf/lrkF7BZ1w0Fr6r/h34r6ByYYpnuMxSLusU
 EE3rUZ7QObpcRBCsO8vKGlCyZ+6GAR90I45tNUS/sI62HUIY5mn4CCiDrxb5Cz/2V5H5Jg
 DjnMv+JHmTzSBCKcOgr+vTV5wO0YDHKj178ISbeFgPAAL9JJSxlKIYwiNmITGg==
Message-ID: <43e01d8e-7da4-49ea-80e2-c0127b116fba@bootlin.com>
Date: Tue, 8 Dec 2026 16:24:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fs/squashfs: Fix reading on big-endian systems
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
References: <20261125095537.37979-1-pepe.schlehofer@gmail.com>
 <86caa27e-68c0-4432-a232-e017367650b9@bootlin.com>
 <20261208124902.12285-1-pepe.schlehofer@gmail.com>
From: Richard GENOUD <richard.genoud@bootlin.com>
Content-Language: en-US, fr
Organization: Bootlin
In-Reply-To: <20261208124902.12285-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 08/12/2026 à 13:49, Josef Schlehofer a écrit :
> Hi Richard,
> 
>>>   		ret = sqfs_decompress(&ctxt, fragment_block, &dest_len,
>>>   				      (void *)fragment  + table_offset,
>>> -				      frag_entry.size);
>>> +				      le32_to_cpu(frag_entry.size));
>>
>> While reading your patch, I came to realize that maybe using
>> frag_entry.size here isn't right.
>> Shouldn't table_size be used instead?
> 
> Yes, table_size is the right length there. This path only runs for a
> compressed fragment block, so bit 24 is clear and frag_entry.size equals
> table_size on a valid image. Bits 25 to 31 are never checked, though.
> With a crafted image the decompressor then gets a length larger than
> the buffer read from disk and may read past it.
> 
> It is not about byte order, so I will send a v2 with this fix as a
> separate first patch, with your Reported-by, if it is okay with you.

yes, definitely.

Thanks!

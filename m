Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FE0606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MiX3Oesu;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ce9VdoYW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F51860710;
	Thu, 31 Dec 2026 03:55:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uybsBt4GAjuk; Thu, 31 Dec 2026 03:55:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 180CA60757
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689318;
	b=ebhlNS5qPp6khIOBdLjVZUtNFs8TwWZZiN47f7Tl12m++ArsdxbQj8dEiW+5tIjl9nHG
	 QBKKWUWkKW0FMO/ukjZpXH6pIvUN2SVwSvyrpSPFERfQ8XDIWTBNmCO+sryrh1SCl3NUc
	 1sBCL0vkePutlRrkc++Y/Ms+/qwpOR6SURHzHJYOfX0KD0y/KCCufKxR7TPt5efjJhnoz
	 OWx8tdwg4b6jjLE96rZQGmfAfgKjTtN4Rz/Y3/epD9QGrDu3Z+sDe95IJPagqlS4lle9G
	 ++DWuhoycFsy5dTcepYTUHgEf2FjXF8ZQ4HWdCikF/wZFcvu+UwgpS+c3MMeGcy79nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=70RzbiDn2GT2Uf/o4hcPVali7PrnhMK/B0FBjGzV9X8=;
	b=kk+p9VswxoX/hbu1h21Ggrw2kl2pNLzfjPOgHfF07aUF++q85vmrK/29JXh7HFoX0Nrm
	 9wdda24DwUw9spXYBVKVhId3dI3YkMG1NxqonDi1Bba9/wsl3Oi76X3f+uLno6khwgFiS
	 9r1dN1LhXquUjlGQSkciHS3fDCs65rwl4Nmdl0huyL1u3ScMQxg8WMpDZv102h1LZelIq
	 82F9zkMTCfIQToIVvGO5B8WRYJMjimBJdcfxhrmQbCIhYDcd1Lvam0L04o3JM+98liyYl
	 A81r/bemEA2i7auDKMyL16E+vt00xlWlC66rlDo+fJ6RDygtFsVNae6jcQbdUOZkH4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689318;
	bh=70RzbiDn2GT2Uf/o4hcPVali7PrnhMK/B0FBjGzV9X8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MiX3Oesub5S1c+4wPve+33r5PvmnToek2UPGu3HDyfzyI4lx3zpmzPW1dhSbbGDD9
	 PpS8tT1d+wXSmdJuQKfUHUJ9ZFe1D7JOZN4UTaNT/Vq9a3/yU8BCI3VeE+fLEch5MV
	 emD7Q1JnblXjcXA3GU2UHRdjgVQDv06OxeWNU02LG7/KxDQmh3hZ2Hrw5D8ShruBpK
	 mq9TQxwwCYHpPdpk8TW7asOdY43dKoyMxG0MablXS5AK/smzCm/LUWIeijHSGS8aY+
	 7v+c3yzvfWiSZmV7Hp/n3O7/nrpu5q+bRgUZJT1UweqheHJAFuBNwuFJdb2azIpH8N
	 Dg36mFr/fCJeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 180CA60757;
	Thu, 31 Dec 2026 03:55:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C42301A6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B597D40149
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id czRfsz4L7BOu for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1C30C4007C
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=ce9VdoYW
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C30C4007C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:48 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4k0CkY47nXzKnBB;
 Thu, 31 Dec 2026 04:54:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689285;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=70RzbiDn2GT2Uf/o4hcPVali7PrnhMK/B0FBjGzV9X8=;
 b=ce9VdoYWYt+MSnYU/03IhR0gB8mBB9rsL7SEAmfgpT9QOz7+NYm+rTV/d0RPOlHVasBwAt
 SrY7gPSKrTbm/sGHNTBWhSjK8d3BD/eteefknAN/EV1bQyGTR5dTcx1zLLKegyCqZ6RI/s
 D2x1E0vLLXiDncEk+72zrJ9nZXOdvoBPjnomOdrOQXyDr/FnaFc5CrV9YkgKUIh4ZsfQZL
 cADiEqYn738OLRn7fkREYaep4D7MEzkj9yyxUnKv4P1jD390dlFEbEzlFGWiO1Wdm05dWN
 vOFQvP6t8ReA9x6s8Bo6/H7yFSmnactqTHrG+vRbeGonmPI5yoDuOWCks4HOaA==
Message-ID: <0240f723-1a24-4bf6-b85c-b1f31941d3bc@mailbox.org>
Date: Wed, 30 Dec 2026 18:40:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] net: nfs: Reorder nfs_pkt_recv()
To: u-boot@lists.u-boot-project.org,
 Jerome Forissier <jerome.forissier@arm.com>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: e01b3271090c1b6eb4f
X-MBO-RS-META: p4bsn5ucg4wsagfcaqu74h7myqrum18w
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/21/26 6:01 PM, Marek Vasut wrote:
> Slightly change the formatting of nfs_pkt_recv() in preparation
> for removal of nfs_send() call from this function. No functional
> change.
Hello Jerome,

is there anything I should address regarding this series ?

Thank you.

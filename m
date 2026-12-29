Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511AE606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qqw8RhYu;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=L1CFah7Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 256E0405A4;
	Thu, 31 Dec 2026 03:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SiOrm8LJp6se; Thu, 31 Dec 2026 03:54:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 71D594051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798689285;
	b=CuHcYhKEoZeqY4PWtKe4PM1h6xCuun3uuggyP0nMl1HMXbOC/RGr/twB/HfVRTLST+NI
	 5Lx8Rtaog/4zgciLnhLOlxU7z692ulEpIfCpcmerVtKQv+00q2ijWe1eomghZPBKyT6jm
	 bQcjbPr/sh014rTtvl145JxfRnEZECrXWveKwoc1NbrClRzsWLVrFuqEa1bj7p1ld7VVv
	 r59iTGV+W4LCUUdhwV0o2BZtaLmmP0PcvUkRLn3+UlqgHorLfN2PcEjIY0/+5QBRST9z7
	 xEbgby40fdZXChgqB8lyBPHKPz/lDMZtD2MvLYDw3XPcIww+E/MzN081ne05IO6LJzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IsbIzLVorUfpcxxOmuHJ3VO2vmejmBFjXOmR8c4bezM=;
	b=sNuK1VjrE0Qz/n8soce+NAfrCgQxXFxDDaP/PF9+KxogB5X2nWVOc6baSr6zEE0T5F4o
	 0MJNPiGRPju6Z6t+fdJjcZlo6YIYwNPpEjPLLybexvPGtCzczo9RW65KqoqJP7k+JeMf+
	 VzuFY0TOwX5x45bNMAvw576TKf++7uX9wj1kYzRAlgJOT68HSK8fjGrWv44Z7fmBYnXmk
	 5qBgzoXBtR8H/q8F4dR3ntXq+D1d3psaXcqV7lGHw6QtlWiQsoBEiHSPpq6ch99HvwPiU
	 K2BF2M6E7dMASneFY3G4l9m/EJnf1TJ7v6ISNfOx6gLFCG0F4S+Z/2RhkZfz9m6q4vA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798689285;
	bh=IsbIzLVorUfpcxxOmuHJ3VO2vmejmBFjXOmR8c4bezM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qqw8RhYus8DR1DbHVQ6cf2nfVOXszCV6prfDjdPXYrM4+Hv/0P8mVgrkbMryVKW1I
	 1NVmXYI7wuz03iM10jbeHN/BvIj8d4/AEVT74ts+O5fycspVW46YRIiP8YVxfMionp
	 rhqZ/5zjJ432MMaNTxx67f1rjmNXHORZfWQpy5Hmyyj8biDRIrWuxjun+nr7HbjENE
	 +oR8pRt2dR4EUJ6XgRGnEitDJlH9ik8cAnWDkYZd76i4VBRt1iFAYJE1QOPzpAHb4s
	 UTu9sx0qAUAwfaQnYJxvOt6f6juYkxX/Oc+Svp+iphX1mUtzsGAf7nilAlC4exThq3
	 Mh5DxTPaAjrrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71D594051A;
	Thu, 31 Dec 2026 03:54:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 91F9B33E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8F29240149
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NSLgGXMdV-ZB for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 03:54:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 528A34007C
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=L1CFah7Z
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 528A34007C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:54:38 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4k0CkM34z0zMlvJ;
 Thu, 31 Dec 2026 04:54:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798689275;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IsbIzLVorUfpcxxOmuHJ3VO2vmejmBFjXOmR8c4bezM=;
 b=L1CFah7Z3XeTgUZfRmI7E3XbLRJe555ga8SpT13/y7C4C+sF5z8uHWVnBS/iYec9biFNMb
 yqjGcxJx2wlI/c/6oDjkt47+aZyBaYaZ+uzvIHsHqhSpkT7YX7EtGe8KBMjCClY5VbF+r7
 4mN+zkBORaMV5HMZHQ0Njv/c8KeRHESKzNwsOpyfP9wO475gRUzo1pxHHejmhnHrwlOaEj
 /EHnLi7YMjZj7HK5Ne/brLR4oTtp66DDParEUlHOQn2tsMgrrd6UAQYEHMFQ8Cm/irG7X0
 bSVQjauP/R7Mg0BJfOXHYLvCglxykD+VzTGdraRocnWh0m9oT4GsNKL6EnJ6yQ==
Message-ID: <8dbcd144-f800-4a23-9e84-83894e8ebfa2@mailbox.org>
Date: Tue, 29 Dec 2026 23:07:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 02/14] env: flash: Merge CONFIG_ENV_ADDR_REDUND parts
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
 <20261229-clegoffic-env-flash-erase-v5-2-e055d9382a80@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-2-e055d9382a80@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: fbfab38caed135adf06
X-MBO-RS-META: qoc81j9knjwsey7u4kuicugaxtm3rwr1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_24_48,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 10:26 PM, Clément Le Goffic wrote:
> From: Marek Vasut <marek.vasut+renesas@mailbox.org>
> 
> Merge consecutive CONFIG_ENV_ADDR_REDUND parts, no functional change.
> 
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
What prompted the Sob line, did you change the patch in any way ?

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC24A606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0afJx+TD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQV1cLsU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C4EC40573;
	Mon, 14 Dec 2026 12:08:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CZKg0UUso296; Mon, 14 Dec 2026 12:08:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB66840576
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797250113;
	b=C5u24vVz1DtR8JX2H5Fgc3V+GiXE9SMPZuEYxnWcwwLLu6bcoBIcld4h0DRDdbNXVBLm
	 DF0+r/Qbe7K/0Vl03nSPwhqbfQkcOg5owSsuaVClEc79JNtu0DyIxn6ilavUNZ4dsnU13
	 pc7IDdAq5tiQdve39634XEFoHhLguGwnMvfeZA0EznPTPCnJwS5u2nliYcRt/6j5GFAls
	 jePngkyBP+P42yMJzFHzT+LBJCkqLtALMJSJIhl5J/lLRHnXXTcibJFaIAyKEdgazqrEz
	 t56B6N1MkjVhwicEN56+8KrlRCgCTv3y95cx4HfGgE5KNrWkN7VnljS2QCPLjV1DycA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NTFSmgo412cMbtYniiP06r4XZ+1ikzQiAbd9RKS61bY=;
	b=h7S0+E7gWgDaYLnqoUvCPnJBkraS+9LD9tMo0V7SlpS1YETLTK2wLNejABZyYd8FQObQ
	 Hn1SiDIAeDZsf6RwgjWYDbJNkZXGLIlYEFkkaAvrSsNjudeYCUezRrMwq1b9+ufESH4W6
	 zSUzzpGn0MvOoRuyHi+l7vwUkov5YqLp7wr840c0rjtWA/0EfwaZMyR4cEODWkHJxaAj3
	 SIPtVJHuXhNv6ZiA+L1Sw3EnaslyqfyTY6CtDWXtq3HU9sChpkNhQJxsdFDDTgl4KOb0u
	 kVqjumCi9IwZuapzw5YF/YfFzf6nWg6u95NDdq+S4OnPRna/VGvvcpgdsiVORh08PeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797250113;
	bh=NTFSmgo412cMbtYniiP06r4XZ+1ikzQiAbd9RKS61bY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0afJx+TDrOC0Vb5h5LYXbGcKjHoHwO4QaP2Q7u6XGYk872d7KZPXa5v5+hJa9eyoN
	 na3olibo7f071uqfIyp9unGaGzW57wv0x/mqugudf5NVrBcBBjvRWk6BQioW0qcyOY
	 ycybM7357PQrnEZ2talIHmql8zgXhyaKhsSd8VIZPze7iNR5DfrhmWIqB/pFfqDaN5
	 QMmHQBINf9/PUOTpMhEaVAkt5wUMkV7Ze+uobv9YfxMTWW3VQz/9iIKhcFm7awNcBs
	 Pmda7OUPIB1xryrDAlPdfTDq3cZQqVvlFCUeuCBkfdQxS0UNCAXHuYsopwKIBex+Kv
	 jXKPiPq1S5mrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB66840576;
	Mon, 14 Dec 2026 12:08:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 635442DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:08:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5565140130
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:08:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WSGUFvrveZt9 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:08:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 98CAD400E2
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=oQV1cLsU
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 98CAD400E2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:08:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 33093601C2;
 Mon, 14 Dec 2026 12:08:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41FC81F01563;
 Mon, 14 Dec 2026 12:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797250108;
 bh=NTFSmgo412cMbtYniiP06r4XZ+1ikzQiAbd9RKS61bY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=oQV1cLsUB6YtwpUbERcH2i11fK2VfL5X67bjYMOMQt1qbkQ8HvmexN5Fj9xpg0h+F
 B4oG8rL/wC4tFfWFFGTs1Rx6sfBGCPNYEj+mfwWMuhaCcJqTp8z8Yv5pQxIQRRcYYy
 B0Bc0DW+y5HfMkJqCag+r1CRR5I5kcx/psj2txkLnYz9I1iiHv8UpKjkH409WvObXE
 Ck+P1SM156JIqbmkWHtChGxiXmyUVV+Q1av0nqdIhBRg1QM8ygxyvUVCFqtpMOnryB
 eyUU9IY3hxGrMgMHCwSX1DNoNdBQPyI/wybOOGTjmjOnmkEyfghf8aH4FOUzkLqcDE
 apvctHweRpTFQ==
Message-ID: <3b8c8b24-2c8f-4bde-9d73-afcdb9bcd0d3@kernel.org>
Date: Mon, 14 Dec 2026 14:08:18 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 14/15] net: add Microchip SparX-5 and LAN969x support
To: Robert Marko <robert.marko@sartura.hr>, trini@konsulko.com,
 lukma@nabladev.com, hs@nabladev.com, peng.fan@nxp.com,
 jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, marek.vasut+usb@mailbox.org,
 u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-15-robert.marko@sartura.hr>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261211133730.975206-15-robert.marko@sartura.hr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 15:36, Robert Marko wrote:
> Add support for Microchip SparX-5 and LAN969x networking.
> Currently, only the "management" ports via RGMII are supported.
> 
> Driver is imported from Microchip BSP U-Boot[1] but updated to use
> DM_MDIO, modernised parsing of DT properties, PHY connections etc.
> 
> Signed-off-by: Robert Marko <robert.marko@sartura.hr>
> ---
> 
> Changes in v2:
> - Patch unchanged.

This is a huge full driver.
You need to send this separately, to be reviewed by net maintainers.
Split it into logical chunks if possible, otherwise reviewing 10k lines
is tedious.

I would suggest to keep this patch series for MICROCHIPSW arch only, and
then handle each big driver separately (that adds support for different
blocks in different subsystems).

You need to also provide some documentation on what this driver
supports, what is unsupported, etc. (what is the lan969x , etc)

Eugen


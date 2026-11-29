Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E5F606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 02:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pA8k3Jsi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 260E6405C8;
	Sun, 29 Nov 2026 02:05:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I5kwYDZA4iNj; Sun, 29 Nov 2026 02:05:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 707D3405CB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795917920;
	b=LJcW9s56wVSqRS7ljrj/pi7eVLqchFgecEYv4kdGzJ/joJMVg/AqYDmid2dxe7/uj0WF
	 SXwjI4Mv4QMBEXkZ9QgacxIpm9VtRLtAtEQPKRLvOvfSOYJdPtY7uk+fZon0TWl+Q4NDu
	 6w8lhzm/5ExttCG81GHHU5Y0A0a7/uHTIsSPJG9JIoMZqeR6u8XvGMzYebej+aKTYOSFI
	 O5pQ8LR82itUOjuca0LqOUQDXlch7zDAZQQ68Mp5KPBRhQD3pHWnHS3/66MTe2xn+yEn7
	 zyBDOIb2lqJ+Xh2egusKzBjdZH9D7MolgFiw3Gt2DJe51lUeSqWumOTAxJflup6bW0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795917920;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7FuKNJtMohPTCko+gduxT6mbPpHfNAnwBt0if2IKgwk=;
	b=MLmOr2tQjPCGeZTWtq/Xn0dWxRJPn9nDv2Xvbs0Uu7ft5qWGmEfIh5HZU7Z0/o/o45rG
	 9oJvxznQjCyrAEj3TFG9tx+MTFctzT4D2bO16psciEVfuOFSj3bfpr3cnw2Ggie+EMCP3
	 gT0YClaomOP7Q4qxvSsOPLmRoVZnsoZUMzcVdSiBPBIl0PUyax01O0vxJdQu8G+Gan2QC
	 6aL4nqYFv5QGscHuK5z4+jPDQA59oJrjwRkqny4RBBCwpUZ7HHV5zpfwz7zhW1hCTxOin
	 CtWe5NxsITRCmI0nsvPjhbSZJSiskpWCejHvq3GoJCMF3XGC7bT5JQjeEeTdO0E+CUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795917920;
	bh=7FuKNJtMohPTCko+gduxT6mbPpHfNAnwBt0if2IKgwk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pA8k3JsiA2231mJ7MwndKAMlvnNXslrx7LQIy+FVpkod7vlADgj4lZZ6fCPYy1M+H
	 mDWlz9oNuWJ1p8mawhP+VIJL3647x8VuFegQApDCdDo6jsh4cudXCORAp8VsGxWRtk
	 S3N9itfsSabQCFnO7+8UrUT4+ENx3uvWC+2O88a+JuGseHWT8NN1QOupcnEbqIMDcm
	 NLlN4JCm8qeik1hfdvWe8Y3i0HRARywTlsgsDW27FFFKTdwLBlh3mckfhl/uB3z1XF
	 u06G6NT/d8dUimpp8TE5RdZTQeCuBSmFX4JfhUR+gYyJwVMkQHuEAJVEofpzKIBWFP
	 sIxVR3Awo0Eyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 707D3405CB;
	Sun, 29 Nov 2026 02:05:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 344133C0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 02:05:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2632760614
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 02:05:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KFF9-Xfx3nsc for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 02:05:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4C481605FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4C481605FA
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 02:05:17 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xXUHz-0000000066h-2CZw;
 Sun, 29 Nov 2026 02:05:15 +0000
Date: Sun, 29 Nov 2026 02:05:13 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Aristo Chen <aristo.chen@canonical.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 openwrt-devel@lists.openwrt.org
Subject: Re: [PATCH v2 2/2] test: boot: imagemap: check the data-size bound
 on a direct read
Message-ID: <awuIWR-L-9YKkuWv@makrotopia.org>
References: <20261115143134.25791-1-aristo.chen@canonical.com>
 <20261120131113.1044702-1-aristo.chen@canonical.com>
 <20261120131113.1044702-3-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120131113.1044702-3-aristo.chen@canonical.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 01:11:08PM +0000, Aristo Chen wrote:
> Build a FIT with an external-data ramdisk that has a load address and
> load it through the imagemap storage path with verification on.
> 
> The first test declares a data-size of 1 GiB, far more than the free
> memory at the load address, and confirms that fit_image_load() returns
> -EFBIG. It counts how often the mock reader is entered and asserts that
> this is zero, so the oversized image is rejected before any read reaches
> the device rather than after a failed transfer. Without the preceding
> bound the read is attempted and fails with -EIO.
> 
> The second test makes sure that the bound does not get in the way of a
> valid image: a ramdisk whose data-size matches its payload is still read
> straight to its load address. The bound refuses a load address inside a
> used LMB region, so the test takes an address that LMB reports as free.
> 
> The tests need the FIT loader, which IMAGEMAP does not depend on, so
> they are skipped when FIT is disabled.
> 
> Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
> ---
> v2: add imagemap_test_fit_direct_read(), which checks that a valid
> ramdisk with a load address is still read straight to it. The comments
> of imagemap_test_fit_oversize_datasz() no longer refer to
> CONFIG_SYS_BOOTM_LEN; the test itself is unchanged. New subject, was
> "test: boot: imagemap: reject an oversized data-size".

Reviewed-by: Daniel Golle <daniel@makrotopia.org>

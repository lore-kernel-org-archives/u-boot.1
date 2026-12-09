Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B69606A692
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 15:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e2JmUUBT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frIOw0/k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14A9040360;
	Wed,  9 Dec 2026 15:25:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cGhfdMUBm3X3; Wed,  9 Dec 2026 15:25:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3A9104043C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796829921;
	b=l5h/n8el8iaRYNwkERULDB4kP+tU3hRKpo+l/yaIu14U2UbpAWzo/kHSuRvzpqkYV3h2
	 c3fOpEi+lpxinA1uU9YSuQNhaK51X4LeMr4fF8J5eSYi0MP3BByPocZjSKoELOHiJq2Rn
	 UENzYs6xn++lFP7jv65AlmhsXYW/Gvh0DfpnMQ/cHXCbRgzrakitbN8hPqaZt1K8UPx2b
	 2XJ7I1CCPQvEo+oIbsi3hYiLbRKvWgeS/XztkoWXhfLSSxpqCyh3oKrdW7uttyM2kICC+
	 jstTkSw6QRuQ9z/d5mxh6NenDKkbGbcvnNr4mE0mCLMmSoUVHtEoxa9q+zE3m5EbZCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796829921;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TPfg9ZXCOLpBNCNNu5f6FBzcB1hdlDK28RvgbE9Yqs8=;
	b=tLM+dbzcARj3Sy0zV24/B9pclSd2mtzUTT7G3ieeVOYWAjaa7micVB8YyRaXWp+zvtrQ
	 lxgNLhMOVzlpscdykJCaxKk/6J5dU62geHU0y+0Nrb9oYZ/t/lwlLskXfVWjaI6CdKJLw
	 YqwnbDcyPZ1jiGKfxzBnz5ZTXUuMFEmtqLpsRRhviIWKjFgTo/A5/F60ujZ3qK31XUlgn
	 QFiyPBo+MZKcZwiGbyiSQITVI+CXTWc0muy7QQ4gPBNsednwoSHSVnYKlLmEEO1SRkT78
	 5AjuzCJMtRV8Wi46IGGJF1BnZ1eflI0Jyaer7uYYzLq51NXurUIb1qYgLak0ulBzvcA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796829921;
	bh=TPfg9ZXCOLpBNCNNu5f6FBzcB1hdlDK28RvgbE9Yqs8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e2JmUUBTILNA18R6i+QOv207ROOkd7LoVVecQklFsea5VmP0kbQDAyNSSHNN+Bg0Y
	 njZ0X/BQasqjbBu799CrMmm2r+fpfFTP0vLCAMF4hI5VyRP2IL/95wktSdffj4Qw8w
	 vLs5VUdIjRIlrMB3w0Ek3CHT1Vyw0EySgFseDm0/NIiMLfc92GPqwCArbn05aYl8rC
	 3JyKY8gJD9jKrMzDqn/vMXTwdxo0SBZKhpRamOMdJRqXbaKAv9IP3zFr71W2DAv062
	 jpS/Wo2VnsE5uXsH7/B0QpuNCygnCWIc8kK/9EQOt9hZnKRz6jb4gALvroXixn9AQK
	 n8aerWvn1eG+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A9104043C;
	Wed,  9 Dec 2026 15:25:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 35F89372
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:25:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1B6D64008E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:25:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HHYkjl9CiT6b for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 15:25:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3D82940076
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=frIOw0/k
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3D82940076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:25:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1AC3041E43;
 Wed,  9 Dec 2026 15:25:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DEB51F0092B;
 Wed,  9 Dec 2026 15:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796829918;
 bh=TPfg9ZXCOLpBNCNNu5f6FBzcB1hdlDK28RvgbE9Yqs8=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=frIOw0/ke2yPxJR7WbTszGE5i88uKUiGL+83e3kRwgyo/1RpcuirNxlVtsKdHctjS
 AXWnPjrJ5Ncv1XpHAGrKi3VDM3/GQv4kFyd/nkrouua3+AoaLykcWLXBwtImMZsORA
 Ar87zoHnnyAnbqSJYFZgRm5ehTocPB7kMVu2dZaCL6BQgv+LNJbRn1d3hy+gRGWSwz
 TuU2RAErAewZOK5v/Cs8NXQzLnivqh7iDDDi6AwPWgn4c1BvVz/cCX/BLiyx74AqYT
 wjbffWE9oSzSfZVsIQI+LFXWJ3qtce20QuDrbTS19BI4FyU3L33psC+mROUrGfYm6e
 rH0iHph0jCiaQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Filippo Falezza <effeffe99@gmail.com>, Sean Anderson
 <sean.anderson@linux.dev>, qianfan Zhao <qianfanguijin@163.com>,
 u-boot@lists.u-boot-project.org, Guillaume La Roque
 <glaroque@baylibre.com>, Steve Rae <srae@broadcom.com>, Maxime Ripard
 <maxime.ripard@free-electrons.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Filippo Falezza <effeffe99@gmail.com>
Subject: Re: [PATCH 1/3] lib: image-sparse: Cap the bounce buffer at 8 MiB
In-Reply-To: <20261204-fastboot-nand-v1-1-ca2c67e58c99@gmail.com>
References: <20261204-fastboot-nand-v1-0-ca2c67e58c99@gmail.com>
 <20261204-fastboot-nand-v1-1-ca2c67e58c99@gmail.com>
Date: Wed, 09 Dec 2026 16:25:15 +0100
Message-ID: <xhkdb33s6pjc4.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Filippo,

On Fri, Dec 04, 2026 at 17:14, Filippo Falezza <effeffe99@gmail.com> wrote:

> write_sparse_chunk_raw() copies each raw chunk through an aligned
> bounce buffer of FASTBOOT_MAX_BLK_WRITE blocks. That is a block count,
> 16384, which makes an 8 MiB buffer with 512-byte blocks. But the
> sparse block size is the storage's, and for NAND it's the page size:
> 32 MiB with 2 KiB pages, and 256 MiB with the 16 KiB pages of the MLC
> NAND on the NextThing Co. CHIP. There memalign() fails on the 64 MiB
> malloc pool, and every 'fastboot flash' of a sparse image fails with
> "error writing the image" before anything is written.
>
> Size the buffer in bytes instead, FASTBOOT_MAX_BLK_WRITE * 512 bytes
> but at least one block, so that it stays at 8 MiB. Nothing changes
> for 512-byte blocks.
>
> Fixes: 62649165cb02 ("lib: sparse: Make CHUNK_TYPE_RAW buffer aligned")
> Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
> ---
> Hello there,
>
> found when flashing a 1.4 GB UBI image into the CHIP's NAND with
> fastboot: the first 30 MiB piece failed right away. With this patch
> all 46 pieces were written, in two full runs, and the board boots from
> the result.

David has send a similar patch here:
https://lore.kernel.org/all/20261117-sparse-bounce-buffer-size-v1-1-bb0c4f7eb99f@baylibre.com/

Can you please try the solution I've provided there?
See:
https://lore.kernel.org/all/179569064498.2141121.9269220371335043325.b4-review@b4/

Thanks
Mattijs

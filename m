Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB989606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 18:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sVjVqREK;
	dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=E8BS6vJN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 71E1360AA8;
	Tue, 22 Dec 2026 18:48:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S7fcoZlvenWk; Tue, 22 Dec 2026 18:48:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDF7360A8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965285;
	b=kCaUXWUSMgP6kCL++eW4voILMjUCJh520p9rrDn34xhSA24n/M7oXraE3Vh4FM/i3qnc
	 BCjCadr+4izWOyauQRHqpW/o8smMjoE/sIvfQrmhnAcIsjsMp8knjx8Wo7YEmIjI0nPG4
	 s34z9cVOIfulSXyqr6vy+hqRmsMlmV2iSjJjczPTsiWE5olhxYwWqIQJ+u5Or392sdwmI
	 C+8QjcJEIVAQHRnop4DXhJKS7sdgodrhK9wB5E+eyD5x/6BCsSF1bhc/0rudTV586kSEF
	 8+/cJwQ77uMEJCpVE+ftzfub0ZLDhIFgR2H9vrMQW/jIo+AvQkxoNetFO67JDHFdTCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g7BHQ6KbgCLib2QM007jzlWNYDeqkbE4/vUwxqmHduA=;
	b=fp1B4vw8jzJSEvfomFX8Oi1VYkD7G5xPWikpVKVhRNLA33fRJ1li5bHm7nu2tTMsGy8Q
	 qbgkGe5G5TJlKKhbzVr7xK34QjcAQfBU72eYW245w1+DdLPaN31VPww2Vp+1kfo6IdIaL
	 vubv21RXwQYFYjKbmJQ6aO4y7uL8sStwEYwK53DIP2HAoWG8nqlw1DpD5qNf/vwqOUbrA
	 fRh7jhHAYyL6Fgoutn3/vmevwQXRG0DUDafHSZtfn/lt5lhKTzOLUetbLFE+qe/74hcPA
	 4PQCAB2tEk/FWRB7hZgRwbxj4WVLyd9+AAiHsVZTA8W9CiYHw2C0sWsYcbLFtMXSqrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797965284;
	bh=g7BHQ6KbgCLib2QM007jzlWNYDeqkbE4/vUwxqmHduA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sVjVqREKmm3uOOGz7PYwQl1aWrcG5apNW92VY0G2TPBM3wgQqkLewCzFPTcJK3NR4
	 59B+rGW0DZ7CE/fmH1NYrA3bMM0qpKD68s6ja2IlV5IDmMvXtkpKiDV6ZTsYE1Hvyv
	 6sxKQ7+GDUk/OHjuiIqLTsAe4XWura1piLs2RQJNRx/fdc3lrF1pQnML3lryNpjlrn
	 fmlG5VcLl+xVnb+hHVZpvZHLTJlYME6O1Zt7gwCKGYGjbRbEecz94y/VLYePZb3A4q
	 pc9V6hdqxB1+OWvvy77aVjq4fDqFC6DewV3kD0A8LUPEjCWTAw/44I9QZfB1tmwnLZ
	 94K8UWrKv6rLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDF7360A8A;
	Tue, 22 Dec 2026 18:48:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 107963B1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:48:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E51DD40674
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:48:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WbX3GJU1vDv2 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 18:48:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 32AEF4036A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=E8BS6vJN
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 32AEF4036A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 18:48:01 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=E8BS6vJN7wFL7zeUInLL9v6TBy4rjWnrZLnqS3DwuLAOZhJpdVRu9+Lv60sOS9MvQLpaYRQpjEdY6y/xrgUKLJiVvEuDxWgHV/p+IAWqa8kfDwi4Kzl4+yFosJhWoXkpcGQ2B6JuuJwIXfhZQq9jAW8pCpwQwdzNwrVp2clotpA=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=g7BHQ6KbgCLib2QM007jzlWNYDeqkbE4/vUwxqmHduA=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797965253799375.0307484780574;
 Tue, 22 Dec 2026 10:47:33 -0800 (PST)
Date: Tue, 22 Dec 2026 18:47:25 +0000
From: Yao Zi <me@ziyao.cc>
To: Junhui Liu <junhui.liu@pigmoral.tech>, Yao Zi <me@ziyao.cc>,
 Mayuresh Chitale <mchitale@ventanamicro.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>, Yixun Lan <dlan@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH 1/6] riscv: cpu: Fix Zicbom/Zicboz detection in SPL
Message-ID: <ayrFvWZmSK7k_0Yb@pie>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
 <20261216-k3-fastboot-v1-1-52556f105a5f@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-k3-fastboot-v1-1-52556f105a5f@pigmoral.tech>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.951.36
X-ZohoMailClient: External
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:09:34PM +0800, Junhui Liu wrote:
> riscv_ext_zicbom_validate() and riscv_ext_zicboz_validate() check
> CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM), which always evaluates to false in
> SPL because no SPL_RISCV_ISA_ZICBOM option exists. Consequently, SPL
> skips reading riscv,cbom-block-size and riscv,cboz-block-size from the
> device tree, preventing Zicbom cache maintenance.
> 
> Use IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) to fix this rather than
> introducing a separate SPL_RISCV_ISA_ZICBOM option, since Zicbom is a
> hardware ISA capability present in both SPL and U-Boot proper.

This reminds me of a situation where different cores with different
ISA capabilities running the SPL and U-Boot proper, respectively. e.g.,
on JH7110, SPL might be executed by the S7 core, but only the U74 cores,
which have MMU, could leave OpenSBI and enter U-Boot proper, and Zalrsc
is in practice unsupported on the S7.

So strictly speaking, this statement is not quite true. But I'm fine
with the this solution. Please fix it up, only describing that no new
option is introduced.

> Fixes: ab15e20ea9c7 ("riscv: Enhance extension probing")
> Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>

With the commit message fixed, here's mine,

Reviewed-by: Yao Zi <me@ziyao.cc>

-- 
Thanks,
Yao Zi

Meow-mrrp-mrow, I'm a cat.

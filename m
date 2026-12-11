Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C49E606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TMWGiGOp;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=DHb7KzUB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2533D6083B;
	Fri, 11 Dec 2026 03:53:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eth5WfLacY0u; Fri, 11 Dec 2026 03:53:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E7D5C60A72
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796961209;
	b=VZQVgKy+4kq08uv7vuY7XWplmSBMQ3chly0IsLUwEgZ/rjVKHOw8JEu7J7Muhfku3kKW
	 jVUIlMNxmbaZv0HlE3OHOQG2dMPYrdNQgX0zpreofWSRfMT8XEDgv/gT5lL338WL3WkI1
	 UCVEI1snzThoDoQ6Cv8YzYM6r4Mq6f9QKxNyFOHU7Ac578WJtS04lHXYwVAqMSA0Bc9G5
	 7jJkyDuRwpMo56mZY60plgJNqmKJqWY99DuNcQoxnyzvhzue20Sk1N39477OGB7Zp6hl/
	 BifaiFTTv1k9Jed9Q1zJwTO8F0uZCkaKBzVTtXVpctRDWgQSJF1JUKcfZQD4+SQTfdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961209;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mEp40x2dwHD45tAjCTueLolWYIz/s0wnDK4wQsAg1kE=;
	b=CjwwQYdyPKeG7xK0oMri9GMs65F73DOCGYfLNounGW1yk3HYn8/rOIU9Ck3qiWAhlsQD
	 DqpEVkmsh1mxQ6FZG5dXiuwokv0/WTE4KkPNtbuJc/ePrPE1xNbC6VU/ARt20VFlYqo4w
	 DB2iS+ruIutM9i1Ag5gwIty50e2/he9R/dPKC/ogpSLLgd3xwYahPZtRkeGZIeh0+TiEv
	 3ftonzLZY1FFOvY+lj7VG3fhQWgE5bjrZQ/qJECKj0xVRuDePGpFAwZiFrxpbj3h8nqPt
	 IY/OZ/1ejQnPAYq047RIuxGk7nq64MGGdggcr4SogioeYDh4bdj0Pe3YXMERq9j83FQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796961209;
	bh=mEp40x2dwHD45tAjCTueLolWYIz/s0wnDK4wQsAg1kE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TMWGiGOp8afo6omBFVrPmVoEeCA3GYe15bTHRqxVBz3lxcvQiQm3ZRpf2c0+DStWP
	 MzVBO1zW62uzvRLB1b/Jo+nbvCHS1+shMACsdjkvxpOgeGC9qzxe4qx/L9rRERCbIz
	 BgPsqx1mtSlWuueKyFd34fvfsRMIcVVFmelAxljRhgWir4Kj2a2GLSH70fe1fu8xiV
	 d/Iflw4W9fgNYQZkKRj7b7THVLKTspX8Tlrfkn8qLpsKVm6jkAhsx4tQ3VbTBXWaoS
	 CEOvCnbhxcuuN320LIVdM3cerlILZbBM8H9ddeNL0tFGhANOgASDeIMF0vZgSAm9NV
	 Piym4obyDr6+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E7D5C60A72;
	Fri, 11 Dec 2026 03:53:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E30C778
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5061240688
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ZXbVAcoRk4A for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A1C63400EC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122c; helo=mail-dl1-x122c.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com
 header.a=rsa-sha256 header.s=google header.b=DHb7KzUB
Received: from mail-dl1-x122c.google.com (mail-dl1-x122c.google.com
 [IPv6:2607:f8b0:4864:20::122c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A1C63400EC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:53:18 +0000 (UTC)
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so782191c88.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796961197; x=1797565997;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mEp40x2dwHD45tAjCTueLolWYIz/s0wnDK4wQsAg1kE=;
 b=DHb7KzUB6ZMcSjz0Dvn+2IRBsd1y1yiAGnsxBAZ7nkRSvltRidtZGQBYx6I3A2Vcj+
 2jCccMnfZrxVqXFz6Y7un0p57dHBm9GSxQH3TLfgPy27CRmzPPFmi1Brurms4wTDqSYr
 FuTEe23sp28rqniZqQaFIVSrBhGv7XxX7OCqdMhfSstGm18J5IAwnh4ub5KI1mZko7jQ
 gnB4tpSsk2CBxN+3IJNMwEjtZN/h43UJSOXAZh2PKf0AfBoKIyEqGTg4IkYCyPqAEe0g
 0xeRjgxJJ89s5ZKsPiHL8hNGUZOJxHJyY28S7NMl+hiUETWVbVo9UGyrJYQq+aroF2rs
 DItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961197; x=1797565997;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mEp40x2dwHD45tAjCTueLolWYIz/s0wnDK4wQsAg1kE=;
 b=2L4M2zlNlbQZdNzbTlduTP2d3FAgYnnCb0SjLFEBpg7KzktNWqlNaixp+zAOZbBc7e
 1cImv4yAFTSpFO280MGDbF58tmZGH9n4llqM6dVQwJ/qJFrVfHeLCN7fhXdRs6hzSTTy
 xbRWYKYY63WEKDwioK25rp0pbBcXG+3BHM/EoTRYuUOvfdr8YlC5TWq2z7BBAUwc6yLO
 RrxHtpnFtU/nMVk/8tvXl5Wrxkf+feB6yW4k/s2TQv/5yZMw6+owfDMBdGJIQR0dzp4W
 E9flxVRZi3VhshiCHzkZwuEdgLkxT7Dk+l/x+DOf8CY9+23DgWOB3+Y6VDo/2+o19A40
 stxQ==
X-Gm-Message-State: APuU4Z+rkYoIGh6W4GufN5wIq5HCp4zv62N1kDE/ci9hOOXdiy7V3zM8
 PE6wWlQry5FonlTqZereXtCtNbnwcGylfu1au3DFhHpeZbgTmeBcLgiODrNuxvqT0t01loF5zLm
 VPjowGDgHBW1eksPk7FAI/jNF3sNxgRZYe5G2ImCgwHcrArkJLuOybV/xe3z9lMqnheBzxc0ljR
 Z1yPhDPbTysUUHoo0uzQ2RBJ3sa4ArBESIv5/JCWXA3VZ0x975ANi7rswu
X-Gm-Gg: AZFdTZeBjQ4Aki8hDv7KtmjADKGsa956cLR2C9w9LV/OkLv7KCHpqSqd5HFqc5JAjU+
 SX8KXjhdm4mIPtngpyNWHZNZx3GgqARj8crdthq4+lmu3klMIKKzJwo+tZLHXVPtCn6jR56RaDN
 f3fHfZKXrl9OG36RjJc7g/uob0PPX3l4Ngg28kUn5oJCYLxf8WyBBAV6MJvSiA0tpwJrtOrBOSx
 uZNqQJY7L/8idcy+/31opMJ1MA6zbmgCr/BobAxSCuQSBEH3p/znDMj59Lo7IxiLILjHkdukkR7
 pMyNRd4okfZcrXl1mA+KQO3TKgCDx8ka/kr7k9lDAy98ZuVVp+MIao3vAbPnjFstD1w+h8ccgfL
 +92pZ6nipNmTrBC4/y46ukX53RDgjfNbvIqS44nbZfkRkJ76G3ecv1UvKprxdSvMhU2d63Xzuo5
 753/ltRN0u/7atxEf8D8Z0xFdierkhWlPiZ2YJ13/8M3/6CpzgRj2Cx5mrQmS7mr941PPD7onUI
 znHQGfaZUotV2eR8ComOY0MS4il+hqrfmNbVT20IDP6+mCjRnEdm4lBtBUnASXRBn+6o5EnBVgD
 LxqhuxIrJXeSgUGtsSPrneXobspvwyUg+UDD6YlrctBm
X-Received: by 2002:a05:7023:cdb:20b0:1b5:1a41:f3b6 with SMTP id
 a92af1059eb24-1b614d06416mr1170928c88.4.1796961197085; 
 Thu, 10 Dec 2026 19:53:17 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618c54848sm1135605c88.15.2026.12.10.19.53.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:53:16 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: u-boot@lists.u-boot-project.org,
 Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>, trini@konsulko.com,
 rick@andestech.com, ycliang@andestech.com, e@freeshell.de
Subject: Re: [PATCH v3 0/2] riscv: spl: Add BOOT_DEVICE_UFS via common
 asm-generic/spl.h
Date: Thu, 10 Dec 2026 19:52:56 -0800
Message-ID: <179696098137.1299324.7233585373412327338.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261107020547.2021618-1-urvashi.sharma@oss.qualcomm.com>
References: <20261107020547.2021618-1-urvashi.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 06 Nov 2026 18:05:45 -0800, Urvashi Sharma wrote:
> Following Tom's review of v2, add a common include/asm-generic/spl.h
> with the BOOT_DEVICE_* list, use it for RISC-V, and then add
> BOOT_DEVICE_UFS to it. Other architectures that do not need ROM-defined
> values can switch to the common header in follow-up patches.
> 
> Changes in v3:
> - Add include/asm-generic/spl.h with the common BOOT_DEVICE list and use
>   it for RISC-V, as suggested by Tom Rini
> - Split into a move patch and a BOOT_DEVICE_UFS patch
> 
> [...]

Applied to u-boot-riscv/riscv-features-for-next, thanks!

[1/2] riscv: spl: Move BOOT_DEVICE enum to asm-generic/spl.h
      commit: bffa359cefd8d9d6f9ccc106f3e6415119ee7fb0
[2/2] spl: Add BOOT_DEVICE_UFS
      commit: a7da92b954d443defc2c923a88a4499b17761ff8

Best regards,
-- 
Leo Yu-Chi Liang <leo.liang@sifive.com>

Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73473606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 19:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZQ3Dbh+y;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=l/pSE+74;
	dkim=pass (2048-bit key, unprotected) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=ENbkp8gy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76D1382097;
	Wed, 16 Dec 2026 19:33:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4KJsdRfXee_8; Wed, 16 Dec 2026 19:33:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4E6748209C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797449632;
	b=CbZRRxS3KVLL12kS/DXt+VnROMh04n7Czng4Ws9HyGduvE0YkgHbg2N9LBNM1PUoRjd6
	 MnFpOoMmv8c5mfSWoLc0Jb02Cpcj8e2Vo3Im9n7uGqQrTPZ5mRaQ0RAlx868ZGcSlBJGA
	 O8wB1nJE+/GXdPMCb7QrWrcWm9Q41eQq8rubzTWUhi+YpJl4t8VjQqWQO3rBQSRCkrsoW
	 ceJrIcq1TDXGxQ+vdh8Ta6NZ9GH+idPIReS1cOJG330OuTY0qtiBhUs5uCVYr9wA8Mnjn
	 wwSXY6RRuQT4/ejapdPvXUPigzTILfGNLW1bZAn0PwCBXul+/sb+DSBWxEfQOVpr7Nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797449632;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bcjxVpdBSYK6dJHY1M26dYH2rNkODdA8442CsD9P0pY=;
	b=U2MckaguKGluCaF95074RIgdV4zI1EaUrpUHhR3geJUFD+CJmPkIGUVAk5qyjJQ0m2Qe
	 YZgkuTgmDkSAGOXeQrUbJTVxPWitp2C8asx+6zGv85/0+VIBAW2h6X0YvCwynMA2Yr2x3
	 68JuyN3rAnNNKDnZDhdWNMyr5D04C6xxk1qKherapIrjJd6hM4O5GZfMPLzOrc3DKpo2N
	 QXEpFBG9Owa64fxCFAXJYVUDexp3sasm8aI5C0zB0x3nIdjBkukDcq/dLH6IjRHtMcswz
	 bfc4QK56rZ3lPkO2kpD7l+awMN3NdbxcUtn+75D4fLg0lMDkM8Hx16wZqArcnssShaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797449632;
	bh=bcjxVpdBSYK6dJHY1M26dYH2rNkODdA8442CsD9P0pY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZQ3Dbh+yYIfcIF3T2/RhA0OLPwfoZ4m85m4V8wD0HJgwP3oko6dy5Uhdx9qed/FLB
	 emQ/6a4tDsi4MWNBcWfVHmDd3nL8fTJ+h288+HV9aXP3t5Pf4fWxy8QH5in1sFHQ3f
	 mKBaCROyMO7FIr61hvgDT782lE9Z3e7s12iIvCOK5FQ1CYXfTFbSr/WF4RxWBglTiw
	 Ho1N0B+qPNQ3OZxhw9IRj45gTz/i6tLk/6PmkjpsDfrmZQGhc4OnNSWgsGzcg+yP7D
	 om6lb0oLFU4xlOgJJFyrgtwA9heO7OG9r8Xyp93VDRE9s2+g2IysaU2G6u8X8IBj2V
	 /dxwr7wctoh7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E6748209C;
	Wed, 16 Dec 2026 19:33:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F95BF3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:33:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 81C24402E4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:33:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WbWEbKeEUGDU for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 19:33:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 16EEA400D7
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=richard@nod.at; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nod.at
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=nod.at
Authentication-Results: smtp2.osuosl.org;
 dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256
 header.s=v1-ed25519-20260901 header.b=l/pSE+74; 
 dkim=pass (2048-bit key,
 unprotected) header.d=nod.at header.i=@nod.at header.a=rsa-sha256
 header.s=v1-rsa-20260901 header.b=ENbkp8gy
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 16EEA400D7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:33:46 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 1E8AA84119; Wed, 16 Dec 2026 20:33:44 +0100 (CET)
Received: from calculus.sigma-star.at (calculus.sigma-star.at [188.245.196.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 430BC8056B
 for <u-boot@lists.denx.de>; Wed, 16 Dec 2026 20:33:37 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=reject dis=none) header.from=nod.at
Authentication-Results: phobos.denx.de; spf=fail smtp.mailfrom=richard@nod.at
Authentication-Results: phobos.denx.de;
 dkim=permerror (0-bit key) header.d=nod.at header.i=@nod.at
 header.b="l/pSE+74"; 
 dkim=temperror (0-bit key) header.d=nod.at header.i=@nod.at
 header.b="ENbkp8gy"; dkim-atps=neutral
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at;
 c=relaxed/relaxed; r=y; 
 h=Date:Message-ID:Subject:To:From; t=1797449609; bh=bcjxVpdBSYK6dJHY1M26dYH
 2rNkODdA8442CsD9P0pY=; b=l/pSE+74s3tFK7o2kddfr5mtjQbzeIGeY1m3MLjGOIOMcZ0IHa
 FV7zSmniOVOAR050JwnT6jit8/YAYcSUnVBA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at;
 c=relaxed/relaxed; r=y; 
 h=Date:Message-ID:Subject:To:From; t=1797449609; bh=bcjxVpdBSYK6dJHY1M26dYH
 2rNkODdA8442CsD9P0pY=; b=ENbkp8gyEqVdiBp2ofiapazM2zJhxgrBEPewyMgBifqcErQ5Z9
 LTNX9gLZ93h0Ayyi0RoFxu1vbM0W7N9AdqEMssvywoDM3AUR0hBYdpKseZzFKsLhvKjd20ALyjh
 OdzkzRcfP2/6f7NlAe6i/2uKjL2p3IrKhkgoKJnpFgOOgF/SxnDcbNNExlXfft0Ea8GCEI+Rc61
 +NP486obeTZbR5JIvc5cQEL80e1jcv8quPGaBD1yUhxGIO/psfSEcIsRoiqAGx1koFAxryyZbpb
 diX6mWCvfY2Gu8TzXtLkeUDfOHUZRJ5drlnFrZQGwbwblPGoP1F8Gi81eUftgPSwC/g==;
From: "Richard Weinberger" <richard@nod.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 <u-boot@lists.denx.de>
Cc: <paul.henrys_ext@softathome.com>, <trini@konsulko.com>,
 <alpernebiyasak@gmail.com>, <sjg@chromium.org>,
 <upstream-uboot@sigma-star.at>
Subject: AW: [PATCH] binman: Allow RSA 3076 keys for pre-load signing
Message-ID: <mxqj36qz.9ada4261-6d12-4b79-966d-a2eb24ced08f@nod.at>
In-Reply-To: <20261216192955.239456-1-rw@kernel.org>
References: <20261216192955.239456-1-rw@kernel.org>
Date: Wed, 16 Dec 2026 19:33:29 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Wed, Dec 16, 2026, 20:30 schrieb Richard Weinberger (sigma star gmbh) <r=
w@kernel.org>:
> From: Richard Weinberger <richard@nod.at>
>=20
> There is no reason to now allow it.
> So, let's add it to the allow list.
>=20
> Signed-off-by: Richard Weinberger <richard@nod.at>

of course I noticed the wrong commit subject just right after
sending the patch. *grrr*

s/3076/3072/

Thanks,
//richard

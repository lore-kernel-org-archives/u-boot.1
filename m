Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDA8606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Nfbp+4Xj;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Ukewcxic
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B482740E5A;
	Tue, 15 Dec 2026 21:09:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s0EzsLkdG636; Tue, 15 Dec 2026 21:09:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA72340E6F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797368957;
	b=ThSKt92oF4km3xBAv87fZV0GkboxOHMIa7ApCbHqac6YHCZgMJxCjtfFCLPRZpqQmz18
	 n8I8xTKpA+87MHEtfIK8uIquaKR5BO57z5bEVySRMVd3xeZdigytx1IN6OdsPeG/FRz8L
	 YX4iiGVsgsREjTERSynebKCwupFy4VbdebI4jV9xvxTT+2YWFnvjKkQCpbshFhtb6VWCA
	 04Cxe5s8NsvLXkhxIElG2pnw9VEOR85zlyz0Nnar/Dbk6SG9YpUn4KiPWVeJph7TR4Gyu
	 oPDHHCPAChqYu+ZArWFrYEPEGPqEcsm5j9iGFU+SWFuYUB/pfWRXvMCGO+j++S/sI6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797368957;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=JIjiHhb9izh+ExvzFq8E8Mn1nFGAiY/6WtPCmBL/7WA=;
	b=k1CnRHH9Cfq0wMacRstgVuRxpISs1XU8dKmXt02PWnl273zHriCF6uvZ60UIGbTkS9wU
	 tXdDHN+iIWNrmuDkSyyM+UzDcbe9RRsQd1VZkXrG1hxz3FAf9lUNI8YqtVz0exwN6fjxS
	 qVPXDDurn4j622Jid4c1nY8Gpwr/TjmjZrUmYSqWoZbawI2H9uwhGdcLK4C1xV/yc/kvl
	 9Y06VIrogv5g6TFA4HTpEfagn9DO3Bd1Ria6zJ8sSp4N8Fj4H4UzTOS8TeAEtM+MIB/ja
	 Uj+UYne3MQe9dK8SrAzrUpX01tWZaprumDmFhmZuCCIuMkLCgIyYQMTWhgXfbW8oiEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Ukewcxic;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797368957;
	bh=JIjiHhb9izh+ExvzFq8E8Mn1nFGAiY/6WtPCmBL/7WA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nfbp+4XjMFkxuwCZgQsWd8tTSJtKSH9ZtkECGHZG/AiLhg3dI3m3Z04dAQqtkVsIx
	 oPiFHh/WmDtHNpo4kHc+SvLuKAOVbCxJMvqrIf3owzigB1wwzAyZ3EyiDrRBF5p9ZR
	 XU1/bSBD8ltNHPbp5JVCx1cHCxz0xLyR0pleNAHwyqAg3GOaNoVdgPRg8I3PuAhLik
	 rdM+PhIX0XbY/9O5IMOlYndoO6WJu5RfbkH/A885vro+G9vUrqiRTGTG22/LIABHRC
	 PjsyH/eT/9/zcAF5CrwOxg7VxpZUY6nXQdygy9NihLVll5DJ3Bu9mbE5nbL0qFziIh
	 pVPsF+GGKj4Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA72340E6F;
	Tue, 15 Dec 2026 21:09:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EB1F31BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DCDAF40D03
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WDtFf-AH9gGr for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 21:09:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1779840CF7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=Ukewcxic
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1779840CF7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:09 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-8649b7326adso852065a34.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797368949; x=1797973749;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JIjiHhb9izh+ExvzFq8E8Mn1nFGAiY/6WtPCmBL/7WA=;
 b=Ukewcxic0TMbu1vKBBJMvZjfGQOC4f1pY7YkJ4BY5WlVjvOKW3Qbxcn1kN+rxNmAdw
 ZMQcoyDgw9t1NzSr4hb9fHcka7d/MUsLWaZOc6SnLwwr7b7ptM4h5UKqsgtHtJ7KAWdP
 3FaKx9UD7iD0df9J7MqK2v/yHNtqF/TnnWnUo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368949; x=1797973749;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JIjiHhb9izh+ExvzFq8E8Mn1nFGAiY/6WtPCmBL/7WA=;
 b=kGeDB7uIvgMzo8TLNVyasd+jGxOnObbNrGShgZ3wlNxspioxYlUa2TDUVSlaGJPCLV
 JX4kci7FBk77SAJiFdg13ksAibvZ7CkQXSAjlPbR1ZNoZjPYYnDx1b2nvmLaRx/302MF
 8tT5yRUUhbD/S2/UPVyrB/y9iH9U4gE3RB6azsbADhcmJi/bNdp/0ADEHC13o4esrPvR
 CPvWEGuwaIAFUfi0CVWutgTwb7S9ZnQEo6NpwKj2AO1fk7tE1UdNsHXGmFsCGotPdgfA
 5JeA3rrO3A8wli11npyGzgsdTaKjBhqQXgSjcKixARo9ecJVqEnB5ebbvNAKuPMFtDrE
 MDmA==
X-Gm-Message-State: AB4q+uEup7MDDo65y7DdNZ7efeaUJiBPZ31WHKr7vSYbCTboEDZYAIM+
 CZkjVATxeFxmX66GtoesNh2UB4AimZSoa7j5NSN1csXTCrzbP67RAGN76TVrxCfyO9JYPYELtdQ
 txH/3TstRP24m
X-Gm-Gg: AZFdTZeu2Ao+v9O9eYih38bhChhlClr2wkjkjUkg3smcG8Lhs4iha6NOQ/VFMlWqYPW
 awhMwurgu/nXQbkbWirNFVoqsbmvh3tp1lJ5RqfPT3nr3ZwqvhDTiOa0/p0JiJfa+beqTzmB4Vn
 P0ctVO7+pQJ3UAhEMnxe6hf2/JbB3X+SHlcHc67SBdcHcXn640GPIUCHx6Fmd1974mDynbd8DBT
 6eacDu5Tb64UMlp8Ug5lHL3vP0Ht90vn7Zia/tB1Bh4PoTWBiLK7bocGSMj5DKq4GCunTg6ZMHr
 N/sptArBLWR99u2RkNxnwU26BMJ/0GeeF/GR/AfQjntnpG765BJ/NK2x9mDi+SRAi6VYCmdVs6C
 1+yR+A84irla6LZ3XdjO3EkeVbUAsGlpPsdqI+l8ZxvHHmjrU2OCaGOFHymSN8HvU9ekNeuUfwA
 +2uFbgrgdP30QzwaI6TUKjBHrQYU2xeDp2VZ0p+X327Fl47ISI194ea1t11yPAV9uenzTtzkDDA
 yqfncXx2ANXJA+cBiCTaMrsYNjjNrdz5uT/iyASGq+kkCN57pjZrm9Sxz2lV4Jsz0ERDw+Gd9nc
 6g5VwfYhQY7NDRiCI1Jx5EaTlTasb8A0R9LminmYSx9kVi7cZLNQtvXvROiwGzWNjij+L5G6dCo
 FS/OE7jE5vEFcnr5PkKl97c64OQcn63ux7syBb8tKQut9YMZgGqXO8ezTrJx9BsbpCioh9J5Hn9
 gWALLeiScU3xdIDElg4ILikzYvOzoNDQ==
X-Received: by 2002:a05:6820:c2d1:20b0:71d:f9da:c1fc with SMTP id
 006d021491bc7-71f69c4db13mr290139eaf.70.1797368948786; 
 Tue, 15 Dec 2026 13:09:08 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596142c8csm3049218a34.7.2026.12.15.13.09.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:09:08 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 Joao Marcos Costa <joaomarcos.costa@bootlin.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, linux-btrfs@vger.kernel.org
In-Reply-To: <20261125124259.95636-1-pepe.schlehofer@gmail.com>
References: <20261125124259.95636-1-pepe.schlehofer@gmail.com>
Subject: Re: [PATCH 0/6] Avoid 64-bit divisions that need __udivdi3() or
 __umoddi3()
Message-Id: <179736894760.528351.1274559488164218322.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 15:09:07 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 13:42:53 +0100, Josef Schlehofer wrote:

> U-Boot's private libgcc does not provide __udivdi3() and __umoddi3().
> v3 of the mpc85xx LTO series links mpc85xx LTO builds with it and added
> both routines [1]. Christophe Leroy asked why the callers do not avoid
> '/' and '%' on 64-bit operands instead, and Tom Rini asked to update
> the common code [2].
> 
> Patches 1-4 avoid the divisions that make the mpc85xx LTO builds call
> __udivdi3() or __umoddi3(), in btrfs, squashfs, mmc_berase() and
> get_win_cnt() of the mpc8xxx PAMU code. They do not depend on each
> other. Patch 5 removes fs/btrfs/dev.c, which nothing uses and which
> holds another 64-bit modulo. Patch 6 converts the remaining divisions
> in btrfs. U-Boot never runs them, but builds without LTO still link the
> ones in the RAID5/6 code. My reply in that thread announced these
> conversions for v4 of the LTO series. They are sent on their own
> instead.
> 
> [...]

Applied to u-boot/next, thanks!

[1/6] fs: btrfs: Avoid a 64-bit modulo in __btrfs_devread()
      commit: 685558ae3d865767e31b3184f1e3c53485f7a256
[2/6] fs/squashfs: Avoid 64-bit divisions
      commit: 1a17283d8cba0accfa570a37e1cdbff1ca538d2b
[3/6] mmc: Use div_u64() in mmc_berase()
      commit: f0c659f93b9b5dfa126cf54546ef00d24d41f706
[4/6] powerpc: mpc8xxx: Avoid a 64-bit division in get_win_cnt()
      commit: 424425943d5a4c97052b5fa6d97c0b85e35c9f90
[5/6] fs: btrfs: Remove the unused dev.c
      commit: f895b3376aaefa6098e87bb9f313d608430dc5c3
[6/6] fs: btrfs: Avoid the remaining 64-bit divisions
      commit: a34893a9956bec27e1166e7129047ccf93d291f2
-- 
Tom



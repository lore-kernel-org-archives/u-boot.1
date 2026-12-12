Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74966606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 14:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=giT+YSf+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Atgp8T0i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 030A98116E;
	Sat, 12 Dec 2026 14:27:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lSLn06GVrwC5; Sat, 12 Dec 2026 14:27:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4A4C080F87
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797085637;
	b=VlPAdU5XcR773Z63Tc+aa7ih9Jph0sBlbP6rXHWx7qItYlHwLfwBgYjJr+NlKtHQmQl6
	 y4ggln2MJgeRHlFxeD3yGO9zo3AbicjXKBfNWofHFt2uKBO8c1o/ZrlKlcZYxglaFVaFs
	 rvWkjCA46XsV0Ofw0yqqeN9CO2SYWeUnWwah87dWaS1iOS+g9yhzdoyq5uMbp1PTAaM1G
	 q2j3QhQ2ZkgnAl4WWSdzHxfJHsNxnvqDOPy6Zceo0oH3gCC+PbK/JzEh4M4IKTwCA4NGJ
	 dMpH597kdNHUz2u4uuiWmuSXD+ZT3wYVH3FI2uSHwRLFjYfaseit61lK0wj8c+HqrMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085637;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=peX5Y9t3Va3G0FtXvH0kCByuRqvbvLS1FXAzOkQvSx8=;
	b=ezPLX+hMgtDRrPi3m6HVLGB6habDdU4ZNOsvhq+PHTEBx2D5A1RZJivMntIvAp2vqQCW
	 0ffr1zMno6K+W14Y7MiAMM9AhiTho0qrotGYvr1XdCa5pFlj6//5uYKaAted+raGef35+
	 jPVT1qs0YaPm4BDOkbi9JSRVeF6UUiuXmq9lJX3VfI2+2BmfgsJQkWrOs3kx36Xywd8D6
	 tN8o/thllvRZF1X2B6uYpnn4TfwvY2uTpFTIjEGd3kZnyD/mUu7rj1FfGETG+yB/kSbaI
	 fp1QQ91Rp5A0Mn9yhOdtBDfXu7kYRkV1tTsdtgrcdVvPYzSCzhl0vTtXkQvUf3wEcvw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797085637;
	bh=peX5Y9t3Va3G0FtXvH0kCByuRqvbvLS1FXAzOkQvSx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=giT+YSf+71x/ptwlk0r4QhsqbHQkJq+8flwceoFqyMCbR2Xd5aun0uIvHM1SvfSsU
	 b8klJ0FvutkTp/Z99VZp3ebXpMeRidNiAo6FLCMkR8IzaCeYi4pYJqDM8sfnYPJtXk
	 1H2hy3bCdHz2qxV1RzJTY5fJdlFL1AQV28fICGyamq+6wcyk466xDM/CmSnZkTu/SK
	 LQT5/+sgyb3ep4GTBwX+Ow5eDOaGKzvRMxMyK3lmbqLAFrKdGVEtItOHfjW0FFrzpf
	 lhx4QXJlDEQsk1gZcGOWvHgwnzpiP7IFR8C583AVm0htXiQaKhYaLWbJ8q6RMl5X4l
	 hwch59NYynfbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A4C080F87;
	Sat, 12 Dec 2026 14:27:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 53038364
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 14:27:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4494D400C2
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 14:27:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id co8PK_vvrD9r for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 14:27:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ACF9A40098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com;
 envelope-from=alan.tseng.cs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Atgp8T0i
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com
 [IPv6:2607:f8b0:4864:20::62f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ACF9A40098
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 14:27:14 +0000 (UTC)
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so11157605ad.0
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 06:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797085634; x=1797690434;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=peX5Y9t3Va3G0FtXvH0kCByuRqvbvLS1FXAzOkQvSx8=;
 b=Atgp8T0iVp0PR44Z91TFh8pmCtRShptrYb+sW/hZBIu/+yCyxorsOTxPfNCGEIoaUv
 u7770C6MR/S0DrO3/pAR1Kf6lE/pFKpLOn95nDWJkU3dVer8TngN08sbfOW2YBRr4PsW
 U3oevP+LB4OFB1CDB3u9Ykl6gnxeBJFSR8b6JX+86d66AZ9LTUXY0xsbsFxiosbY8UxF
 BsJveBHldE97DyKkWW5kDrtmx0AIRlwY84Ve3Ux2tJ5DVbJCs6Bc+YJK9PlTjVtBdeVY
 03jIn2qBaS+Q5QyjxxgbSFGVf+0Ux5VeCHoS5vEQA+W7txKAk4iOLAy/59YtLnsh2/mN
 JBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797085634; x=1797690434;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=peX5Y9t3Va3G0FtXvH0kCByuRqvbvLS1FXAzOkQvSx8=;
 b=1I1R6nGWFXZRNOENb4n6YLKetxcPIpvCdeT4WCUAUP8fJh96pZAnMzO05WIx6e/HbH
 0tPp1wsIqglmJSp/65iyuembbgybJ+1P7VX+DDVZdy9sAqG1sPScbAatMEDPU6Zzcb/r
 Y3GUtLh6FC6N8mJ9L3X/v9gWZk4rO75hSatC3KXpMGojUt4l+QLbCRz5k9rR1nMWuxVk
 sHENObsruWLJlcM/eCf9m61JvwCg2u51ZB0PjFSj9px9SN3UlgjsNmIt+T892APRNyuL
 UB43Iesl3Z+yfyc5P61kjerUWaIUUDkyHFMJqsCDNDjYax5UX1lZip6oWY3Uj4F9SLf4
 6JlA==
X-Gm-Message-State: AB4q+uEkCPMEzu0fmazUTn2Eqz2s62ZIQ/tMrSrS+7rWx8CH7m0GPChu
 m2ux2iLS7p4+plOf00kAHta6MXM9B/jdKhhtuAhVhTSuac2DFka7SOVE
X-Gm-Gg: AZFdTZdiKskHl7895w7OtjdkVe/tmbMdwCsMqnO19Y90GQM2kt80nBGgV1DBw4N/7Po
 5iLYY2J2YH6N0stfq2xYcHFLYL0I/5+87qtE4r923vUmUf7G03rT6L2d/ToWH9WPsdzPobK/L4Z
 4crCamOuzQNbEpi4UFYQCN/5sxKXtqFga2e+aXSoILEwRTsmBQfx6ahBp6Od10tukihHY3TKIVJ
 QPrDGyP8aEaPoNcvEWklR+s8+a7cGN6q3SBrDS9FbAszu/HiP6kMUwwD1ZpE3mg0FoqAZhIXS13
 F4hcYZp8JA5TfmBiA6X3oDirq2xCccu2uZk15+AGan9aKLZHGk20ns0ook1ZNi8M7jFqks5oQnA
 JkRuSbfePShhFr+ALlcalgWfuXOaZj78isaYhvqhn4KZ4Ka2lou+QlV3DYfPL6kdmdvsPxYJQkO
 nF0IuuLIQzhPsqhM7+OlNmxpXkQ6LZfCF8I+KuWNEZ4x+TBbEKBTkLuTbMVpiJuBZxC8xX5Lglx
 rBExY/7SgVeMqwd8PSXgiVaqwFHUkyKmAZ9jaY3IGb0GhzraTHKv2ICrpPGU2kxRGKyr+i718/M
 hBSy6vwpX2gpOsYl3l8Va+eaZ86A5sNXnebNMSQr555HC65pCglWMUdzKmuwTbDiV3KXcEt/9WF
 VRwjQG7VxBm50xLA5bDYb+1KT89zpUnbvsy2ZqPwLjTy1L7CXrs30rwYt1gNiOGSg1cgyZC511L
 a/LK1WGi7Z
X-Received: by 2002:a17:902:f791:b0:2ef:ed4d:d694 with SMTP id
 d9443c01a7336-2f4a920e1f9mr8159195ad.4.1797085633770; 
 Sat, 12 Dec 2026 06:27:13 -0800 (PST)
Received: from alanhc-14700.tailb22ec2.ts.net
 (180-177-138-120.dynamic.kbronet.com.tw. [180.177.138.120])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307896esm3882815ad.17.2026.12.12.06.27.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 06:27:13 -0800 (PST)
From: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: Thalles Campagnani <thallescampagnani@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Yixun Lan <dlan@kernel.org>, Huan Zhou <pericycle.cc@gmail.com>,
 Eric Chung <eric.chung@riscstar.com>, Leo Liang <leo.liang@sifive.com>,
 Tom Rini <trini@konsulko.com>
Subject: Re: [RFC PATCH 0/3] ram: spacemit: add native open-source K1 DDR init
 driver
Date: Sat, 12 Dec 2026 22:27:09 +0800
Message-ID: <20261212142709.3748587-1-alan.tseng.cs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261121185739.531651-1-thallescampagnani@gmail.com>
References: <20261121185739.531651-1-thallescampagnani@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 21, 2026, Thalles Campagnani wrote:
> - LPDDR4 (non-X) and native single-rank x16 paths are enabled in code
>   but untested on silicon.

Hi Thalles,

Tested on a Milk-V Jupiter (4 GiB LPDDR4X, single rank), on top of
496cb67596c with patches 1-2 (3/3 no longer applies to
doc/board/spacemit/k1-spl.rst on main). Booted from SD with no
ddr_fw.bin in the image:

  k1-ddr: LPDDR4X 4096 MB (1 CS) at 2400 MT/s (fp2)
  DDR is ready

U-Boot proper reports 4 GiB (2 GiB at 0x0 and 2 GiB at 0x100000000),
and mtest over both banks (0x200000-0x7e000000 and
0x100000000-0x180000000, 2 iterations each) shows 0 errors.

One observation: DDR init takes about 3 s here, against under 1 s
with the blob (from UART timestamps). Is that expected from the eye
centering?

Tested-by: Hung-Chun Tseng <alan.tseng.cs@gmail.com> # Milk-V Jupiter

Thanks,
Hung-Chun

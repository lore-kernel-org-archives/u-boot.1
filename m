Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FF9606A689
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lHz2MEHH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHhrAe57
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 511788083C;
	Mon, 28 Dec 2026 18:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lufCecPgM7MG; Mon, 28 Dec 2026 18:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B678180857
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798482511;
	b=kIWy3QPUePa1BQsViBnA8lEH/pxu7TWMP+QI7M0Y/i3Jbz6v9D638+i56nOogG9y8/dL
	 OXHPjQSJ5AQmWnebu0UPZYzgNLoTQYUByODTA/vlg7TED+ygrIvMv+0qto/QjLEe26tqN
	 b6YQv+NtSUJQ5njanvmGQj6vLO3XfUsNjvVPKCJYTfmpbmigt1VplW4KJA2vN1bay0orW
	 vYW8u/TewlH3uoILGi58A3rHFtX7UzUz0RWrEZPw8/ysXWrLER+/DXGIVqIi/0FiPh0NO
	 byRscn2ZHwU1AU1pjnrt4e/D6F6ExfXzNcQUsfs3N45bI6jfUKfW4xcC53Oy4VVW7Rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798482511;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VrwFWVCcp885H5RPP9VWrxJVQ2h+eSTrFSMivfUNiVE=;
	b=OthY+2CU4Nf1C9gdQmb9ey3SwutnkUees4tuSKOu42NoDfKkljz37B4yp8YygS6qhLrW
	 TqggBvvsVkE638lONPAvCjPppSz1B6twCN4+Uj9uXgx/LSZ/0bUHdoOU4iGHsTihLaezY
	 1Ds3esM9mZwc2rxRANgbqXpvlDEH5BDVj4nmrUvKul0msn5B/NC5dluX9RbS1d2Uy2IP9
	 nNqZOVM7wN8IFbCn00CI5vBlh1LRw0Aa1cu3NbT3JfwhKHivPaBj+tlrPvg7Ef9FPK1cn
	 y9oxHSa2o8VAogCQkXiQKFChrwmwktzoo6WLhR1cyZJjH0Na5jIOdVYeCSTuu18cJzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHhrAe57;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798482511;
	bh=VrwFWVCcp885H5RPP9VWrxJVQ2h+eSTrFSMivfUNiVE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lHz2MEHHJq4ABZvn5ord22qLxevTwmyVQHd077cXBW/VzfwO4vY0wO9MUR/PO8gnC
	 5q6+Tf/P4qG+WD6uC898KN0bcwlLvKeBU8FSKeMLniszDl4MlLigbhzLKF2LZWL4/w
	 1hdUeDCOKkPI48wfD+zv+uZ7uH/G20xgw0aKWkP0E/ZHpc2dOtLa2PvEZ4Fm5hsdHl
	 g4Seq5Mbyh1dX0qMm89h2fp5arIpYf6Lqh7eGZCo7ZIp1+k0+jqHeUjwaUA6YqQ3+j
	 Be5WismA5fSy/m6h1aWK0oCNoDtAyaK7HVgEggAVdSmWGTIk6iPYxIYXdiDygEyZ4c
	 Oroqp6+bhGUKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B678180857;
	Mon, 28 Dec 2026 18:28:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AD786A0F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:28:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9330980857
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:28:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fTkm3WKqD4ij for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:28:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A83328083C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::229; helo=mail-lj1-x229.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VHhrAe57
Received: from mail-lj1-x229.google.com (mail-lj1-x229.google.com
 [IPv6:2a00:1450:4864:20::229])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A83328083C
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:28:28 +0000 (UTC)
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-3ae854fd0f5so49547461fa.3
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798482506; x=1799087306;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VrwFWVCcp885H5RPP9VWrxJVQ2h+eSTrFSMivfUNiVE=;
 b=VHhrAe570Z7Unz337Qu/T7sgywgGqmp5lwjlXgxWGU2k0jmHJ2QmNMWiSvBjE+jmes
 DM60VHXxIRiRBBLyCQfIToTDnmdl45CfdIq8mw4SSO65FgXyGmCkF3FYlihrf10p0t2U
 RGYw1LUcjpKpA7V4gptvqHFVjQdZDIME1J/c7GqrE65l5tXM7u9ZoV1Ffrw5px4lhpKs
 TS2I+khbsYdBtDF5nGvfJadkU67cHB0/HgNcl910qrj1Qlx3azhgHNb4cU3eGRpdr2GY
 ynBKfIAsdBodlooAfSilb2fmtFiNvxYdSL/PvBMzVFe2VkAOB2OlPUF2BHb00DVfAaB5
 pRtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798482506; x=1799087306;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VrwFWVCcp885H5RPP9VWrxJVQ2h+eSTrFSMivfUNiVE=;
 b=OwVQzAdnznY2dZ6/gCUbA0FO1KyPVEb06VP5Y6Czii/PHwp4NTDpKYfRoNG1TETxEw
 YC6XiY229rCE3hsmadKpxa9HZaV1vqsSRPjUvCdwlDaV+hCOZMcRCCZaMHLLj+k28AFp
 TUjSXkGvbwnySjQ7jwRxmDinhx96SZi1F6Gk1P/Q2fFAXyWa7xQhu3LLkpt/Ew7x3bLG
 VkFcxqaAQMMr6IwnBXf6OmHF/fZlsU34q533P3Zh8A/YAurqZNBX1TPZ1FyXA7PtMOvK
 crS4cn02KR63HqXHSvqgfG0VA9TDmjfoWwYEQLa76DeEW9y06z0mqdxdpJbXryB/FIyL
 JWig==
X-Gm-Message-State: AB4q+uGX0x2RsPkO9OL8Cc1ChdppRbdg+UExfiR9zNeyavEG103GC8LL
 9yjNmJIg7xRftONq95raDkEkRit0jFEEF5sW0CL0Tuh761Iupnhw42Zey9F7LBFNK4vwrghdTHo
 F9qCXUozeS4q6O0kBnccqcr8T5VS/mlc=
X-Gm-Gg: AZFdTZfVaOP5gCVNy2Ycy9HsqVI0JCkxI4OlH8MhwTqmWYJXw0AyccKnxVTEMTMMeo4
 3ScHBeJDtI8RZVh3O3ppXLB2Wz9ElddpKy0t2iKOS2QHWrll/6eMjKQ928uXuC3/wUfkcYeNl0P
 25ojdhuwrraLotabbc3rIk/ka44aK3jKAKTRsoLmhvDxDMqNTFWELq2poPWeOc/2EAMBmwooYno
 yo/GE+XUA2rifxG1OvF+GSMijlYLx7TsG5T4R2LDCnrJSeqvcogeqO66sHBjdWMNo6AKT4U64hF
 G4eA6slhSwNWqLmPq16uqEGQVMY8nYFJzBr3JrT0LasHGlbxxL3Vok1Gej0yJKjWY56xdHUiu4n
 Vr2oEb7MyoGYzOf24JbcWViT9Z8DlKiMkYARM/Hs/Z27WNgJNGhy5Tc1iT23TTiW5JkKddiZ/o8
 Nhl7G08ueHpSXJyvFj1GQmV9zsild+MK5IqUqXmteYxQKyRw==
X-Received: by 2002:a05:6512:3b2a:b0:5c5:db80:e2c4 with SMTP id
 2adb3069b0e04-5c5db80e564mr2781368e87.52.1798482506009; Mon, 28 Dec 2026
 10:28:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-5-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165350.1402014-5-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 28 Dec 2026 15:28:14 -0300
X-Gm-Features: Aa3M54ouPI6MkvDXd4w7UZ76O8tgajoxnTV6VxqR4ZNYvkTWjyHOCd_yD5Ox6Q0
Message-ID: <CAOMZO5Aw6bfFFOqXOfDDagb31ennRtReNBiaKoU3ddE7b=yYLg@mail.gmail.com>
Subject: Re: [PATCH v4 4/6] clk: imx8mn: register the main_axi, noc and gic
 clocks as critical
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> From: Michael Trimarchi <michael@amarulasolutions.com>
>
> The main_axi, noc and gic clocks feed the system interconnect and the
> interrupt controller, and must never be gated. Register them as
> critical, as Linux does, so that their parent PLLs are kept running.
> Their parents are not changed.
>
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Are we guaranteed that the currently selected parents of these critical
clocks have already been registered?

For example, video_pll_out is only registered in the next patch.

Also, since these three clocks are registered in SPL as well, could you
please check the SPL size impact?

Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702FE606A334
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 09:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L0Ptc9l0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8NEt8zj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A2CC84625;
	Fri,  4 Dec 2026 09:24:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bfhNM4I1h2dq; Fri,  4 Dec 2026 09:24:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9CBD7846E4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796376250;
	b=bp+P8uy0wB9cmHAxMgDtSPlJFXiOF2hR5t3D2zegsMulY+GJt1ypoxM1GZxmz+7lYdo7
	 l1G2Wpc/kCH09KHuBhPPN0mkTEruh7V0JJszjiK0zWusl2DZcXxYP3AgVH9TQhPUFAftr
	 NPHfe1DH0Zhi3wEulVlD2W9WRU39hqYm1ktFMmNQehuhQ1d3sXdFu9lLKi5MFqq0pnHA6
	 LQWenSlpD9CBIKbhPgIk5/WKWel3Q7V+QAGQPn/uJik+smtLNqNzOsZhPPXPLu4Uv5xa9
	 3zz48RDseGRtaLJaNpa8evqA171FPDwaRd2LUOpbt7+1B/Jrd6FYbyG8gW83L78CWZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796376250;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HYr6hb7PMW1HVsGUlD9xxkeG6YN5XXFQ5UBAi11gLUs=;
	b=RdUzFetX/enSMHzV1WqSB0JSPFuLUxxufQFInIJAwI93A7I4TE0JfBxOFRXBy8ocPJOZ
	 k6JosClyISdIfPJPYL69kiGwSq7RMm8XhEGyUhDGdSsZZE2Emp5UFKHdLc1uzj8MmFH6z
	 CtcZXjqOFsvHdZn0793pXK/fawDU5OIdGxYeUmgZzuEUMuB2tN/TukGO6tKnS6vLvv/V/
	 5KRn1NCdRpQ2bfjHRs04+sO284lP//Xd4t+umCir1GyNLnq3Zk3fDiBpF2gYeK3exyoVZ
	 C8WXruT26+TG29XXsikoes97G2/8Edlv2Q5CrEkbUvgln0OHn1lXOS3k1UCttF8N+ag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8NEt8zj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796376250;
	bh=HYr6hb7PMW1HVsGUlD9xxkeG6YN5XXFQ5UBAi11gLUs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L0Ptc9l05CuvNcrxmkIvx/Bf2aa1GVgx9OsdvxzcxYkVp+Bw0BASf9O2+iIy0EORh
	 DIwX0Tjd5zH5iTFqxjqyIZ/lnSZu4TdD2Oe3ujtlB0bPxNrwhIA1jY6pZXNQC5vcUp
	 IGldqXIli+0yhZtU2G4OkB0R/wx0pNfEH8TKTziJCgoSawrxX196a4hO/qq83wASnQ
	 D7LacO+jlQfTuj/gyJ865ApviKsvVFHy3ZZtIRefKZkirN9LBvjQhc7UKP0v5u2+2Z
	 6Z6tpGQNOcrqBb7m4BGVtGGQcdkrPvSdxHCOEF265kMDrzEZcVZyMYiLfkwPX+n74S
	 SbHa5r9PqIJbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CBD7846E4;
	Fri,  4 Dec 2026 09:24:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B766A2FF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:24:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9D5D4846E4
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:24:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kqq7qUDuZsrq for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 09:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0507D84625
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=O8NEt8zj
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0507D84625
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:24:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1F2E462335;
 Fri,  4 Dec 2026 09:24:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0DC1F000CE;
 Fri,  4 Dec 2026 09:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796376244;
 bh=HYr6hb7PMW1HVsGUlD9xxkeG6YN5XXFQ5UBAi11gLUs=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=O8NEt8zjSeFEMkv4p6ZcLPS2dRuhUUVc/PST+zXSOuIcxn3MA8tecms4CyLx/ntKX
 P835Xta0OFAgh8vaQwX8FjISpg6vDfgbJ58Y8iQzMrnt84PowGE/bInOCDoxvPbFUK
 /ihvoSF1s6lNmlwzvEfLE1AxEiMU2GDGYG+Rpd6JUmYpuIHHcm1jJ96mpV9dJzRJ1K
 i3xZ6o7xfS6iMEjJe1nizR79ffufVWv9PkmrCd3xgnGBV69y1OgkL0yRnwcE52lJV+
 d5Y1pROnt24Nof60fRXmlkptwYpivXPrzWKg7XqIZVNjG8HkNLW556T7I+6Okuglym
 sJN9UyMJxdiqQ==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Tom Rini <trini@konsulko.com>, Vencislav Atanasov
 <user890104@freemyipod.org>
Cc: u-boot@lists.u-boot-project.org, Janne Grunau <j@jannau.net>, Rayagonda
 Kokatanur <rayagonda.kokatanur@broadcom.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Casey Connolly <casey.connolly@linaro.org>,
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>,
 Lukasz Majewski <lukma@nabladev.com>, Marek Vasut
 <marek.vasut+usb@mailbox.org>, Fabrice Gasnier
 <fabrice.gasnier@foss.st.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Honbo He
 <hehongbo918@gmail.com>, Samuel Holland <samuel@sholland.org>, Mark
 Kettenis <kettenis@openbsd.org>, Stefan Roese <stefan.roese@mailbox.org>
Subject: Re: [PATCH v3 08/13] New SoC/board: S5L8701/N36
In-Reply-To: <20261203234332.GE3176972@bill-the-cat>
References: <20261114-s5l87xx-v2-v3-0-083bd20d8ded@freemyipod.org>
 <010701a1dadd7890-e99508cf-cf4f-4a49-93cf-9b899353d12d-000000@eu-central-1.amazonses.com>
 <20261203232145.GA1913204@bill-the-cat>
 <010701a23e3f4094-d3528dcc-ea6a-475b-a9f2-2eddbfaac361-000000@eu-central-1.amazonses.com>
 <20261203234332.GE3176972@bill-the-cat>
Date: Fri, 04 Dec 2026 10:24:02 +0100
Message-ID: <xhkdb33sd4cwd.fsf@mkorpers-koolstof.csb>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Thu, Dec 03, 2026 at 17:43, Tom Rini <trini@konsulko.com> wrote:

> On Thu, Dec 03, 2026 at 11:31:02PM +0000, Vencislav Atanasov wrote:

First of all, sorry Vencislav that I've not been involved in helping to
review this. I somehow missed that there were usb gadget changes
involved.

And thanks for working on this!

>
>> Hello,
>> 
>> What is the correct way to introduce platform-specific code in a
>> shared driver? I tried #ifdef CONFIG_S5L8701 but b4 prep --check told
>> me to use if(IS_ENABLED(...)) instead, which is a runtime check and
>> not what I want. How do you prevent platform-specific code from
>> compiling on the wrong platform altogether?
>
> I'm not immediately sure of the best path here, Mattijs do you have a
> suggestion?

Yeah, checkpatch (b4 prep --check) is a bit too zealous with the #ifdef
versus if(IS_ENABLED).

It depends a bit what kind of platform-specific code it is.

Looking at the patch, I think that using #ifdef is fine here.

However, maybe we can use clrsetbits_*() or something equivalent to make
the code a bit shorter ?


>
> -- 
> Tom

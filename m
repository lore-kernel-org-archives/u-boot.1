Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B73606A329
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FoQPmE/4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMpTdzpo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B0D440B47;
	Fri, 11 Dec 2026 13:39:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wJJxGe0FRMZn; Fri, 11 Dec 2026 13:39:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E1B740AFC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996377;
	b=Fv9pGDGYHX4z1XA3ns2VvIiQc0p66eX44Ge7kDsKSxXi6UIhYsJHfttERCEkJr08uJBI
	 ArcEkOqvWSrrPkdzoL3SlYvW8Aq2W1QCwpmtBnucHwMDn5bJKywv0z2uqfwbRkLBLJcxx
	 PTH5G47vXi/p7kzeInO3bW+unh5okSkiXnYNnsHi+7GSgfH8sSlZBbSm2ve4QXSZAsu8V
	 vJyBSSF14LuL3RHYgXEX73EX9HFYO6q1YbPmwfPthniltgzzzaA73PU2rwZDpUl6eYjus
	 nRBIFEdkRMvEj6BBG1pm8TbDW+pgSBsKNcpm0NXEPwEAYwcbDx/iCTiw3/+Ib0t/2fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996377;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pQ+6BioANRHVYo8pM9zsm/CQ1KCdx/7rmAeS40+8Y0g=;
	b=bwM0728CrUrSDFawO9UDOfm7cpkl5ncu08e/Mlkc5knmW0QIfq8NPPpNw2X+d1VPL+UL
	 hT6Tbqg2l9q8NZZxuMHdCwfbVEqoae5lcl9Lwc2f1fpIwX3tR3RInlkMBt91p3f0FTBtI
	 yQa77138rMuvbybXifJ9ewzqtC7cShdIRLFUV0a383SItsvWYfnmC8hyQojGHwF9bNlap
	 G7wFgBYPxQdkrjRIiVnpE1qHUIb1hkXd0Z7aZIBLMQx1WEFT5rAul/yIoNMoYdnm7nudq
	 haDNZH5RGn+NTFxKEeAorfwyZAElIjWdgfxu+btr1waJ1vG13vEeGOGcifGy8UnXrPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMpTdzpo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996377;
	bh=pQ+6BioANRHVYo8pM9zsm/CQ1KCdx/7rmAeS40+8Y0g=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FoQPmE/4IPpuHc8DlA7TFtbNK3U12k79G8YkPYlkRTlQivAP+UbpO8tWYbRG6Ye9w
	 MMv30FYaocfK95tn9iEfCiLJOvKFn7abGDOEP1M6TY+51Z0XDUoXhREHPYhA/e+CQs
	 71Nwp5YpbVi3NT7zqOPkP25LSLBoNduW+RsJUkJFH4I/oKON3a+7hGOOZcM4HvpLi4
	 kO7xlBvN6VfBG/cw5j7q7X2MfSwUaoHfVRdnAontj4iSggPD/Kv40ir9j3Rml02x/4
	 2R5eJzqxA8v43TyFGox4NEw5/neM/wx2HRjsmO24msEkTsDQX7HjMaamf66JdocJfh
	 rvu61qliEZkfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E1B740AFC;
	Fri, 11 Dec 2026 13:39:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A02262FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:39:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 84FAA40AFC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:39:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bapsXnrbZ7Cn for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:39:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A9803403E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eMpTdzpo
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A9803403E0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:39:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6C42F60F9B;
 Fri, 11 Dec 2026 13:39:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF4C1F00A04;
 Fri, 11 Dec 2026 13:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796996372;
 bh=pQ+6BioANRHVYo8pM9zsm/CQ1KCdx/7rmAeS40+8Y0g=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=eMpTdzpowTv+F3Lk0rljG/vI4V5cy55HNEWdGj4kcNl14e+kxAX1QICI/RO82+1sP
 wPCQKYsGGt2/gDEdAkMs/CjT+pBjMzk7rmGkhVy7KQhZmb+c1AuJHfzJ3JMnKZ1Ohh
 BmNr+3tEQ5yn0EcIMVAKBBX9S9+3ifsMz4IWYYmAe5N9gJSEzmGuZFXDlNTg/6hKo3
 f1q/f0AqRyhGFwP/cwErAmdkRksDq3AD7ORrZd7YaDzPbRXRv2NYLaqiuiXtjReCdD
 qeK0tqAA7EuefRkNRHqwn51caCnYzooCWbAH13Lx1ly0ljaVYDE8CLutLy421cUOlI
 0gx0R8VyaXy6g==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>, Jerome Forissier
 <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, Guillaume La Roque
 <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, Quentin Schulz
 <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, Michal Simek
 <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass
 <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, Carlo
 Caione <ccaione@baylibre.com>, Petr Hodina <petr.hodina@protonmail.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Shahriyar Jalayeri
 <shahriyar@byteray.co.uk>, Mingtian Li <limingtian@email.szu.edu.cn>,
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, Casey Connolly
 <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, Pengpeng Hou
 <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, Julien
 Masson <jmasson@baylibre.com>, James Hilliard <james.hilliard1@gmail.com>
Subject: Re: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
In-Reply-To: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
Date: Fri, 11 Dec 2026 14:39:29 +0100
Message-ID: <xhkdbfqw4ndgu.fsf@mkorpers-koolstof.csb>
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

Hi James,

Thank you for the series,

On Mon, Dec 07, 2026 at 11:14, James Hilliard <james.hilliard1@gmail.com> wrote:

> Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
> lwIP. The UDP server shares the legacy protocol handler so both stacks
> negotiate a session and give the host one response per sequenced request.
> The TCP server handles length-prefixed frames across segment boundaries.
>
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

On the 5 versions that have been send, I see that you've not responded
on review comments.
Please consider replying to review emails to explain your rationale for
these changes, rather than just sending another version without
replying.

This is documented here:
https://www.kernel.org/doc/html/latest/process/submitting-patches.html#respond-to-review-comments

Which is linked in the U-Boot doc here:
https://docs.u-boot-project.org/en/latest/develop/process.html#review-process-git-tags


Without replies, it may look suspiciously as AI usage, which is "please
don't" in U-Boot for now.
See: https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-cat/

Thanks
Mattijs

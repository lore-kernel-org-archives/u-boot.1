Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A8B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s5LI49QK;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Hy+Dc2Mh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C66E60884;
	Thu, 17 Dec 2026 22:37:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MUFORo4a7GvA; Thu, 17 Dec 2026 22:37:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C5FC60BB9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797547063;
	b=Gz+vPkKOYwh2rCA2cR+BVVWI0943vND/Yh+eGOojxHiVBYs9tqSHbt/f9oXt+dP6TItg
	 1N8EVn+as6M0Izb0G6EYuoqpWOMQaPxI9GckKxEo7tE2nlf+Y0PlVWzR/1QUcQ/CpEzF7
	 vwUf/X65DJLE7wthT2TqQHoEmKXd6TNBQRXRa9HZHYJqlvQKbAH7eudGKCA5rCcuFAZIt
	 86KN4aYxb4ShJKECuYmVIC4U2/4O3q9i4B7ptTG+I14fGseLxr1xbFCnwTh4B1a+D3Nbw
	 b0xENeSykuDxtTVrVID/PunjwG4cALRFhPqNVOI5eGHh3bLI5ZbwWC3h2RjvCLJk1cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797547063;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=H4LdhpJoe89Z3inmCdpQyr1V/C8frzjNerbO8LTadvo=;
	b=cvcQ7kEyQWe0uQPObNYRfQSwzuR/ulNsIkYaGCl2sz4rwromrC9qIs811P+9Z6EpSVGk
	 KlO5Gy3LkHwZZ71aCAl6wnvyDfjoQbplJAQJaK+GPGzgLWBNd5hOOuKLEPYrHmNjfzRTU
	 rfrvc5hvnF6Tdi75yIZdbhA3fy5ez6V0jlyUDhDROF1EpZCrA1Q5cewRwh7XeYHb1orrV
	 7ofn8xdpnx/7KNOpGoTZkg48UNl7rZszEg5Jw64W+bqz+DV9ETCMlcDA77IbDJmFycGNs
	 fpzF5FmJAMeLK9UPLnqFEkphKqy8X8h+V9wryipPHRZNQ2+1ptcWYSaqoLnKDORboIg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797547063;
	bh=H4LdhpJoe89Z3inmCdpQyr1V/C8frzjNerbO8LTadvo=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s5LI49QKHi6CIWk4oPPOdXBgFVdUMUfh9mvAkHCU1CsJuOv/R0zxBUKiaOUWKOu/t
	 R2yvM53Al/oX1OtpQRheW0fVlykPnWN2FECQTHmnGHDccAhOsd5TQBj0WiR0HNjgpQ
	 ut741CW7aMU9iX+C/D1taubKCgpV3h4xmNmHTASC/lMOnsxaMHQ5s4qf96+MMR952F
	 J0aBBwsPvsOX+BnhqKEXNfvxqphMMcm1INpJMV+ndhxtzki9CmWcMNUdpRB157Gi41
	 NPOdikk7MwvVW392DTNqHCCEeK8tIJqX3I0a5YJ2syVrWkA5wovwMyobQbgMSaDTnn
	 2rcrqcLaYPpCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C5FC60BB9;
	Thu, 17 Dec 2026 22:37:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 394922B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:17:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1BB4E402AE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id STTJQpjZY_qy for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:17:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9815240286
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.70.43.27
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.70.43.27;
 helo=mail-4327.protonmail.ch; envelope-from=petr.hodina@protonmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=protonmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=protonmail.com header.i=@protonmail.com
 header.a=rsa-sha256 header.s=protonmail3 header.b=Hy+Dc2Mh
Received: from mail-4327.protonmail.ch (mail-4327.protonmail.ch [185.70.43.27])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9815240286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797545787; x=1797804987;
 bh=H4LdhpJoe89Z3inmCdpQyr1V/C8frzjNerbO8LTadvo=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Hy+Dc2MhfnIH19e0jzEBV6Se1SAVFNuCnax9eWSCr54ZEY/cPBCiyeqJ7TTTrP22f
 q0SLoimZfnE0ncX8LgetFvCWtA6vjj31HaYKkeZm7hd303Bhz2KgkxRoN1A+k42ShJ
 eJES1jJa8mYDcJZaREH6IRVbQ7HbacpMvoXKHW5iCRWt1ATA9p84xh6GtWafnHS8ct
 NkG5xg8sDfDJkAzG+bKiQ1jgd2tr5J3j7VMCU6L7r0NTisLXR2MzkSJiDoAvh2AARX
 DsiZBUpEZe7ZUpq7HymNGintQRCfNRMmFcj0kJlXMOfKBcvT8dslVsEpzNHUP/TQ8h
 EkrYdh+nukpiQ==
Date: Thu, 17 Dec 2026 22:16:23 +0000
To: Tom Rini <trini@konsulko.com>
From: phodina <petr.hodina@protonmail.com>
Cc: u-boot@lists.u-boot-project.org,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Alexander Martinz <amartinz@shiftphones.com>,
 =?utf-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, Petr Pavlata <petr@acrux.cz>,
 David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH v2 00/18] expo: Add menu section headers,
 wrap-around and colour control
Message-ID: <UXFXl6ddjBeUoWMjVFJcJJjU5PxVmxV9X9vS-dL0jxMPVEd6KAyrHHjVMhRp8oJzO87-t_btDERqAenMcY2guzCHS3PLuOPIq-lAJSani6w=@protonmail.com>
In-Reply-To: <20261216163804.GX3263933@bill-the-cat>
References: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
 <20261216163804.GX3263933@bill-the-cat>
Feedback-ID: 23468634:user:proton
X-Pm-Message-ID: 278bc1279e632ec930803fbdc1d78b623774a179
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 22:37:42 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1





On Wednesday, December 16th, 2026 at 5:38 PM, Tom Rini <trini@konsulko.com>=
 wrote:

=20
> Thanks for the series. Would you be interested in being the listed
> maintainer for the expo code, now that Simon Glass is no longer part of
> the project?
>=20
> --=20
> Tom
>=20

Hi Tom,

yes, I'd be interested in being listed as maintainer for the expo code.

Petr

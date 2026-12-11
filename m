Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77664606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 12:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SEgABiz/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=md2Ad3o/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32A2A60A72;
	Fri, 11 Dec 2026 12:01:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BqGgEnns6BV8; Fri, 11 Dec 2026 12:01:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FD14608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796990507;
	b=irxC4DkTWzvrqlU6j+KkzrhJeroRwM9SLhccR4RWhPZVtCIhEiGHojwulCxbYtGqlP0d
	 KSFZk5JfvEuCL58oG9pUz9vabl0NhN5u8Pv7mhmYOnwdh3IU024BLknfy35NVqAUzx7ec
	 KDxbQ73PGwX7UzBRyF3L0RiPuKD4XHK0Fu0VsNJRcgpyyjkQs98g+oXSjh88jUZduHJqY
	 AHyRVI5izbN/gynC03lc+mVVOxKs3iHDgSbRTHSBuiG1odYnerv55V1qSD5J9theggiyU
	 Zqjpl4mGm4XBQ65wlktmUUgBa2sfqmDqTc4huPAg9Ce8rexKFEhxtg3A48bcyAwk69w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796990507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QSac6lB38PR9zFhXju3ARKROJ04EhN1OJBaEEaF5DUw=;
	b=b4xWKgk6R/CXuQPtmUraLZ29Lfca6TKIs2R5ql3KxmSmOXU2OMlS5XdyZklo2l0JmbKo
	 h7Q5BcUtoz38FoGnRLIABR5ywsYpgPqvmH5dZPuiQMyzNXyVL4UEH62ZyDEDUGtBvtu+2
	 SwP+sDnOktgRXx0OIXWLIGTPod+SGg7dVzkHVSSjP3ghraFNGy5mhQpgqegf11rDanjGk
	 dZ5jQtZKUQSuoGuDYHvrUpM/a3Bvt3kjUHZ8n0vS6jg5YLxe0skO1Vfg61WzhDpzwjrLT
	 qmdaIQoPb50l9GVhiwlEIqTN7Z9eVbzh+szZWRNpdmLn9SCbMP0SOp0cmuaXb/YVdXA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796990507;
	bh=QSac6lB38PR9zFhXju3ARKROJ04EhN1OJBaEEaF5DUw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SEgABiz/r5m017RJQwgxmVTKgkeJOdWJZLSxZqN33nJGvyDlhcmcvT2KOfO4XXcFZ
	 pv8Mmo/BC7c4y5u6nLpBYchkkejOiCJjWk9/XHsEGr9HmD45Ipc5pZIh6he2EdtQm/
	 hUuoHEhGshlqlM3OV2n5RUuoeiP6KuPtJ+jhMLjCZOULnjKPxAG2Aye57zCFDcKs4g
	 1VIhYC0e+Vh38y+OwwJbI03luGKMCMUV/e+xCfuig7lmDrXDxsDiyR2lhVto7XQUEr
	 qoT/3vScz01HCop/ppGjaW9xHf3HCVoyVKdqo6ZvZB6cpNCP91LUZPup/r8riFrm8h
	 QqBLQHIWjxpLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FD14608A8;
	Fri, 11 Dec 2026 12:01:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F2F31BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 359F740AF5
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U_UzTu2XS-z3 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 12:01:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 62331405DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=md2Ad3o/
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 62331405DE
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:01:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9CB6360A8A;
 Fri, 11 Dec 2026 12:01:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F3B1F00A12;
 Fri, 11 Dec 2026 12:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796990501;
 bh=QSac6lB38PR9zFhXju3ARKROJ04EhN1OJBaEEaF5DUw=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=md2Ad3o/sF71rOP1gXBmj4vZPv47HSsbkMYAyhNlpmLcSlIED7n3xuCQzncqHQcwJ
 HBT46onIn6UMYqa36yuESANP5lVsixQ59/IYz2S6jP86AvIsoBKDbB7x08D8MDHrG8
 pDGmHoJFSHYEvD/qK+QNPLUFFg+McTUD+S4KpnOauaYW91iZBrrzwyqHe/EIPBc8Z0
 77kS236BAlqfbb3gBopRXpz2GvJxDJNTZhVnmduhQkXosUdOWxlLweS8McLAdwm7im
 Od1d8a5Cz/2cM8IvPVn5NzpOdZPfWV5LPzrYuM41k5kBwUH3m26vCtwbUtvPkpZVKX
 khox1d3MpcONA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: u-boot@lists.u-boot-project.org, u-boot@lists.u-boot-project.org, 
 Romain Gantois <romain.gantois@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Tom Rini <trini@konsulko.com>, Herve Codina <herve.codina@bootlin.com>, 
 Julien Masson <jmasson@baylibre.com>, Johan Jonker <jbx6244@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Carlo Caione <ccaione@baylibre.com>, Marek Vasut <marex@nabladev.com>, 
 Simon Glass <sjg@chromium.org>, Ralph Siemsen <ralph.siemsen@linaro.org>
In-Reply-To: <20261210-rzn1-usbf-v5-0-32c741284727@bootlin.com>
References: <20261210-rzn1-usbf-v5-0-32c741284727@bootlin.com>
Subject: Re: [PATCH v5 0/2] usb: gadget: Add Renesas RZ/N1 USBF driver
Message-Id: <179699049276.500105.8355449745137596451.b4-ty@b4>
Date: Fri, 11 Dec 2026 13:01:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=802;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=5gRP30sQbsteJyos0F/qeWvFmwCO1ccVFIgawetBM8A=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrG+YjWokB4n1JTAjdn4EesiLARYtfIXfvU3Un9
 IMspIoQNV2JATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCaxvmIwAKCRAZDR20Zk4Z
 NS2UCADYSEj98mpZfJbODwGjjiPGmibgA4Mane8rHIQOuWfcd78iIb53KGm9sPQscPrpqA97hru
 euKm3yfxjCR42gfuZcG6pBUiFwNekuKmNf/4zZ6zHE2K5xPwYY+jF+izSALh6VE1KlLPuklat1Q
 Jcel7ckmWRzQrD5a5Ji+zqCikoIXyfcFGOFNNoTOwjins5AdVsdFkFQ2EM8gYUZxT6qgYJZJ2fD
 467qEihqi6te3Nw3+djQrLHbuFc9BdD2WjSXvUVmeohmlHUr7QZE0+6OhHjCKO/DdfltNvn9Qva
 HQdEh3TKUrBnft8KDKEd/bwolfLmg4My5LtcdNk1EcYKQYG3
X-Developer-Key: i=mkorpershoek@kernel.org; a=openpgp;
 fpr=8234A35B45C0D26B31C1A2DA570338B018144F28
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 10 Dec 2026 17:32:16 +0100, Romain Gantois wrote:
> usb: gadget: Add Renesas RZ/N1 USBF driver
> 
> Hello everyone,
> 
> This is version five of my series which adds support for the Renesas USBF
> controller, which is used in the RZ/N1 SoC. This will facilitate exposing
> USB gadgets from RZ/N1 SoCs in U-Boot.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu (u-boot-dfu-next)

[1/2] linux/list.h: Add list_is_first()
      https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/f3639304e08f3a5eeeacc0ad43c6c7dbc2c3273b
[2/2] usb: gadget: Add Renesas RZ/N1 USBF controller support
      https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/87dd16d346814af1fb799e9c6e5f1b73d59345db

--
Mattijs

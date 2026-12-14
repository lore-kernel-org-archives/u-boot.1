Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AF0606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UmVcUIbM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hah909Io
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E22A380DC7;
	Mon, 14 Dec 2026 09:59:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fXcNaAx5uE5Q; Mon, 14 Dec 2026 09:59:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0595B80DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797242394;
	b=NX8eijs/jnMmE5pFffNSFk4l1JcskLXbJuJT5HSw5EoDmR9jz4IYIaYRvAXpFj/UDLV5
	 5l2khrKlXhJCOj1XePLFm0ZKSS+rRtRosGOYIvxhn+2+5zN0P4y9iaMVLsU2DxhbpNkzX
	 IVovXJo3mp2UgBMUTfd4DSEouEuI35Jtf5gfuIyiGiH244fiRp8DdD+vSvwzgiKO5hRpn
	 kwvWq2vV3wl3e9D8lcfBOuFM8v2yI9XnRoppIiUZzf38zR3WpBFG0LRWDYyt2qmWjEasu
	 QZwvf/pTsITcm6M7is2V1T0Gcax4e85Q0ME5ooIoq2UnAhifmnE6iAhYs7Bqa2dUJeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242394;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7I2Wfbn4lSr2KHZSsFG+mtFI3wppH9JZ3auXm8jrTBk=;
	b=s1NdyPniCaLCDLTTTnpGxhL+2Exy3y4wNqTe6+JrdNGThQZA+GeY3bDPgmjE/oJuCjia
	 3YXKpW12jerZXcjuRSHGvtCF+Wol4HBdgr3h8DByxJ/wGcbtnY4gectevh5fCUj0WPeB0
	 b0q2Sd5X9cEV98eMqTrFohn5jq/D3syHYy2ybcXvdBChgLe0YbSSyKnBXFE33ebXAvP4Y
	 1lS0qck2Wbxe0oLucYVMufO6RpRYxz4Tfwy3xRxll4c+NrH5pz0uNWf19VWTPPwPKupXt
	 1FkMjzvC+d3Z4mLKTMUqOqJA73GjdbETrbNzO2j8VEPjr+Q8QGaJUKL5cfTOsCxAmKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797242394;
	bh=7I2Wfbn4lSr2KHZSsFG+mtFI3wppH9JZ3auXm8jrTBk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UmVcUIbMnekJhQNmlHx2Ks59Rb3FSzz54rIsoITJ/yTV5M4sUnfOTXcQG2I0R86Es
	 GFpdZNFe9XI1dCirrx+XCQyfu6OZaadakws+L6GbBiJfQGhgsDY3iqgQm/Uw6R8W2v
	 BzPAHy/64h2vl3mn9Q6S+PDNWuGE9yV6ClM+uLBCTjS6UcRygrGEuTuPp+OWCLtySA
	 kplqt06c2v2t5/v1Qm/LGmxIKHzLYqRwdXkpjYB1axDbpNURn1csMpjwbLgZtyzCBY
	 RgZ6TrOW3a/Z1o9kkISfuwRBzxD9/VKAjrsRw7oBCG6iKupz1dfcM5O43ta1xF7Q2i
	 cAtd+NXtNv77g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0595B80DCA;
	Mon, 14 Dec 2026 09:59:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F9D3778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:59:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0ED99405BB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:59:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AfcyD5CdpWjy for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 09:59:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 483F0405B6
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Hah909Io
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 483F0405B6
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:59:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EA94461F7A;
 Mon, 14 Dec 2026 09:59:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2890D1F00936;
 Mon, 14 Dec 2026 09:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797242388;
 bh=7I2Wfbn4lSr2KHZSsFG+mtFI3wppH9JZ3auXm8jrTBk=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=Hah909Io/hVOAfrIwdzVZec2jNDj2e+Jopd816noT0c5e9PWvE0k3k7fovmkw7ODC
 B4T8XqhljlpdI6FA08idtGvPQcCtP7GWEdIj0Aa5Y2sd7/MKklDQkl0IqrTRwOE7FV
 Piln5VudPnNLUOfHNHIblPHe45mYTmxZQVCDRLlqOBJiihlWzbRmnJUFZmrZxxC113
 aCd0SNPOr8QSC29CMCmyQXqX8KuLR6S/rGHyEyruJqSx4i5jLs4zOAryfcDx/36TSD
 VQgCE1E8VMG5YhpvZdFyfeEVBmq5Enei67xFA6RiEM1Pqsur+i+DDmN5kC5A9S/M6s
 yjZfY9iHKtNBw==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: =?utf-8?q?Petr_Bene=C5=A1?= <petr.benes@ysoft.com>, 
 u-boot@lists.u-boot-project.org, Frieder Schrempf <frieder@fris.de>
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Xu Yang <xu.yang_2@nxp.com>, 
 Oualid Derouiche <oualid.derouiche@kontron.de>, 
 Jason He <jason.he_1@nxp.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
In-Reply-To: <20261202-ci-udc-clear-desc-v1-1-80ce059844f7@kontron.de>
References: <20261202-ci-udc-clear-desc-v1-1-80ce059844f7@kontron.de>
Subject: Re: [PATCH] usb: ci_udc: Clear endpoint descriptors on probe
Message-Id: <179724238298.502074.16134632015984527597.b4-ty@b4>
Date: Mon, 14 Dec 2026 10:59:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=405;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=+zbVuMKr3gHiHE9PRd2BdeId/ekwu2Ikwag+cIlzSAU=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrH74Rz4euI71ZVQGxW8VJNWkBFxMq0pNACw+21
 fp5JxJAvpyJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCax++EQAKCRAZDR20Zk4Z
 NW4HCACgX59IKbIyVlRiPHvKufIX40okCmy2Pfwdt/H509P+1V9c0cOvUjNGqhyucgo7Xuf7QRF
 lwPkRQV7lBIBO3dBEO5jc2VdsS9MbRPv9WstuS9xIUzSBx6K2ZDySByAc8/Y3y76vxK3VXFzwnS
 Nhui7qejfxz0nB75qxf5txXIkIRD86lDEsXLUhwPYWBvA6h0hbeA03iBwt7+rxM8Td/hgj4BqHE
 AM08HnZTpEWg/D3BT1tHNmEtknjdKOWzXCeNSPIaQIz+AxwpCna7tHO4joDCNV5eFCabF1mi1K1
 0fmnm8SWZOsatYRuV3mui7MMe+uXHmDaPMcyvLOjlld71cyx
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, 02 Dec 2026 14:56:05 +0100, Frieder Schrempf wrote:
> usb: ci_udc: Clear endpoint descriptors on probe

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu (u-boot-dfu)

[1/1] usb: ci_udc: Clear endpoint descriptors on probe
      https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/c398ca4d4a4369f5168ea72bfab6506fa2951869

--
Mattijs

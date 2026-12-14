Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B184606A339
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mTNSQSUj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gaomrjdv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7828F80DCA;
	Mon, 14 Dec 2026 10:00:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jQC3sg5m82JY; Mon, 14 Dec 2026 10:00:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B253E80DE9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797242409;
	b=ZC0W0oAxpwjcl5NOflAAEGhL7fzxLbkR80QWYLqzZgUD4Dbh3h++RYny02jF+0ZYqxi0
	 tFGgwQIU4AvPg8qsfzxJ2A7EudBGAOgcBla0F9SpeLu9cJ97CE95SPfFxExLXjz4sqndt
	 Q5cPxzVhP85E9tZRwEoA4XYIG2tDP9Ju3ulK2Pg7V95JN5mZchapGvMYSXpXokonEOVl0
	 oWgks2i/vhV2msDPG1bNKa6RrVDRVU7fGBLbPj5dtDvzNXy5ApQfRz4KCyMloiSYo1Mne
	 XDcRgQXwYolwgHJkTaYVDHRD9mp+x8NGa5WCcbxkBOQusYwW9l/UwfWDpzXEevoiShg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242409;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yDQXILKY0YpEne873nqmdoVMLkoPlhZGBSx53rb6HD4=;
	b=KqaeVCUuOiAY+37XQlS2QaoTfrlUFxhlrTMC0+2GwQvwhDzx1mP1mo7NGkKZTotlj24e
	 6xxi0qeM2GUIEju4kpbNoEGG9uo6CIb/T3QBaSjGwckYq4FZIjPMETlkm3Y3hyfrOh39R
	 33UqYWKyl4iBIOLxKgrK9uACCY7Gz1p9y7EsyZIef6rzPgSM8psvJVjSm2b5jaBjJxi0j
	 dutcPcUF/Dt8ODQSX5PIjcER+CJZVnwlwCSa0h94E5YY7BNyYqitENk0W3nCc2ZYoOtf8
	 0T7xxcrfaZCkvUEbnfNqFX+cjmI/g+PY5JKXjZs4GR0yFnOHrmu82BEK1kDoqEMHZGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797242409;
	bh=yDQXILKY0YpEne873nqmdoVMLkoPlhZGBSx53rb6HD4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mTNSQSUjUt9eu8y22oiXevZMZiER7z/2scaNl5iWmea31jtWIHNrmrISrpQ7Mx5yE
	 QGFdXbng2LD/YahkI3GnIognC4E8l0dLi77Ac3pAty4IGnwECqmYf2BnRIqY3JausE
	 Fu3nzEZ6Fv+iuSmYvwvo3VJuW5ejMdxEFxEIAZxFY09pLeigoES7/29HUGyEIfESN4
	 Kcuz8cdQBNt+EKLuaChcz5tktBB2nunNB9luR/e1o1GgCPlbjOmsbzjE6UcaV7SJ51
	 jpUvak0Fjm123PGNIhOMNa8WqoeHBB+0X3MWan/TWhkj3JEvMdpN2dTCBxtJFobuWL
	 y0osEKmnyGlkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B253E80DE9;
	Mon, 14 Dec 2026 10:00:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 24906778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:00:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0B1946067B
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:00:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BS_3xd6Lp03W for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:00:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 04F8C6060E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Gaomrjdv
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 04F8C6060E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:00:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8FE0F61F7A;
 Mon, 14 Dec 2026 10:00:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47EC1F01564;
 Mon, 14 Dec 2026 10:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797242405;
 bh=yDQXILKY0YpEne873nqmdoVMLkoPlhZGBSx53rb6HD4=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=GaomrjdvaDo8FLZO9gzA89n9Va0/T3iy0WVhLgX87GP4d6iIZj6onRDfVpHumAZiR
 mrl165ARIYWzmpPt03+R0JgzK9KkqrnwuW+a4l6vET9WOf653QDiru+Q+eio7YlD5M
 6eOvp6HGjn/McNjzulnHyakT9iDj52HtVdyvyYxToTC+evSHY0TiVWxCovsnCGedwV
 Hk3JR/KwHQqwn3JfQ6EzYiys4HkVX5Q5G/R/6kW23AfESEJ2+aNNEvMIKUxmbsV467
 mGxXCbo6ujVa7fqbNi+znTFdgtrL/qEp5iJXYCKJZxyqAXQAUKkzccViKYrvyabSZw
 tvhY6RGmRoT1Q==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, 
 Boerge Struempfel <bstruempfel@data-modul.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
In-Reply-To: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
Subject: Re: [PATCH v2 0/3] usb: ci_udc: fix a crash on a mass storage
 reset
Message-Id: <179724239994.502074.1981533397872154223.b4-ty@b4>
Date: Mon, 14 Dec 2026 10:59:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1103;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=48En31BXwlDINuEEMvsX7b0XushFhjHULoiQH+H0LYc=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrH74jwQPoHq64u6gSMGAh5J4iRnKo6XxvxyzTM
 e0eMDYMgYiJATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCax++IwAKCRAZDR20Zk4Z
 NRRTCACWFnP5Uj99fFKGet6EoVXMZl0N9a9j++YJqauSIRE26rh2J95XCG8Q4FjJF8JSE2uFjpE
 P4l/YfnxRAecNR+1SP4fzFasbIA0tvqtoFdTy6eQdBIGztqwO5vYBEceb4RgOWKXOKiB6XM5WHc
 1sRxVPTYs9VxynQ9Fwp8HoII2OU+L8QVr1JRNUIeI/1bc4BLwETgYHvEq9Avf9uNkuDyDt71lbE
 wQltLJGyJnuzt+vo3GPEF1zrERxvhIBYWmnUv1RHfWDbbrgWF2tnSmxL+9Lok4RTY1DPx72xCsN
 BeyXmsTgJTCKIM2klVihBGIeirbjFcrumHMWhXibArRs8PFh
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, 11 Dec 2026 23:45:48 +0100, Boerge Struempfel wrote:
> usb: ci_udc: fix a crash on a mass storage reset
> 
> A Bulk-Only Mass Storage Reset during a ums transfer crashes U-Boot on
> ChipIdea controllers: f_mass_storage dequeues a request the controller
> still works on, and its late completion hits an empty queue. Patch 1
> stops the crash, patches 2 and 3 take a dequeued request away from the
> controller.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu (u-boot-dfu)

[1/3] usb: ci_udc: ignore a completion on an empty queue
      https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/b4527dd41bc45d3dbe76995a9cd07d9bb03316ce
[2/3] usb: ci_udc: factor the endpoint flush out of ep_disable()
      https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/f71c034050fa935804e65dd5d38d4c569459b214
[3/3] usb: ci_udc: take a dequeued request away from the controller
      https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/commit/79163c61d095f087301577c48ac7d25c608db3db

--
Mattijs

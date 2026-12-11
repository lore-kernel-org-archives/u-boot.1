Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E14606A32F
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VjZbH7fH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ez/8QoFE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 61FD960AD2;
	Fri, 11 Dec 2026 13:12:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9sknidrBpIFw; Fri, 11 Dec 2026 13:12:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6427E60AAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796994764;
	b=IJkv+2+Y5GvFPOOx2NtQpvTH6ke0CiLKenq+8rKH8Y1vIG0qtCUAmZmUyik+tGNpFn3x
	 PutY3MgKjMPdnrhOHHgmZ54IwvTC9VrI8MKISHcXeZKuRpdN4W9OYjuGHndAZcykQkae3
	 cgtK4zQGHF095ZYRDizCHDOOVSwlHkQLO59j9qiTAqooCT9GdfO+1/Jw+nVtyTc0+ckLI
	 j7JI19yNJdZgJ+Y+GQGJ537NUUvkgw+4rxAva4eZopdNFIdF4N/VCn7iTjmgb+5PPHyeW
	 +HjXT6u5gIzRUVSR7gpx+tyI9fJiLLJ1LoSUazXJEyVrme7gtgcZTaKnJKyfidxC9UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994764;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AYXkcSE4mbUjD6X+kH8jIspGyYe1jF4nBm7Sutt9jMM=;
	b=YDvFL0AwNJPto28r69sL6VOAxcqd7ZrDabCZec8RCLlwoYSZBSjPJbvyKW+9HblEl/TA
	 W7Xs+q3OiL3MVRsQXvIBQoyV5lH0Jw57i0RJx1mgAtonnlRXjL1oAAAEXwnT1kLOgdNRD
	 hJTLwWXUTrm/w9wRwlTDQVGm0Ofjk43DibYnsyefYy/66NXhMTD0Pa4PDv0wj8/gXvT9Y
	 uuKDKo7AQZWxvs/ixwrCxnrh7IJfoctYHXAIYOH0bEQJi7nXXktODE334hOVOKRyAjF/H
	 r8wCScIOX7pAppUdVh9+MidXHnP3Eg9oL0XyST4oIcdM01Oon8WuB8vm22PQLgGUuhg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796994764;
	bh=AYXkcSE4mbUjD6X+kH8jIspGyYe1jF4nBm7Sutt9jMM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VjZbH7fHmlYdk6DANtPcFzsnedl0b3ylq0D+pfzW1yT3rvUWEI3nEBDS409s9nkZD
	 iA4eA6fxIV4jYWiDAmKPslUHRnHxHUdE5kOKkkhgvsMSFIhEQLpmzYOEGU58nYoTQy
	 o8EccFX9N/KXyMIhyPqOXKjShr5Xb5pmaLBtEdvXa5lMZuRR7raftkrvLuaJFN3Tjc
	 jRh/wuW7lLN2Dr2DY9/e6d4oelFL5wFaypkXVQJoa9BlyJQS9Dod4oUN+kZetZptO/
	 W4kZ1ujWQzjBObkWk+zcnn5Cu7KxvbqMlEjvKuCmFjo/qltvlWeDLDGkryBszlDHrj
	 ATwje2jjYkMkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6427E60AAC;
	Fri, 11 Dec 2026 13:12:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 94DE1762
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86A86406A6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7uuPJzn-uyuA for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:12:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EAF4C406A2
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ez/8QoFE
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EAF4C406A2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:12:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B80EE601E2;
 Fri, 11 Dec 2026 13:12:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4DF1F0092B;
 Fri, 11 Dec 2026 13:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796994759;
 bh=AYXkcSE4mbUjD6X+kH8jIspGyYe1jF4nBm7Sutt9jMM=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=ez/8QoFEYiz1j1bsB57uiiOnQ1NOjPmfIshmg/bfyLbtSOVkShRCfwGIZDzdu2RM2
 GF4Vx+BDWXbQ9+zw5XsawcIxE5fhMLpV3UUH9SOv5T7tqJi0wwzlo4AE7Dy8QdepuY
 Ly7+nq9kNP2L2SFi4S/VffqYc3rKjjQzK7uNUolQ4YXn9Yp8St3LEJB2k0ZtIsEL9z
 vklgUFAf6u2FGfSuDf+oGhsziku/cTx+fmcrhDr3FyxYjptoC8/79iWNuLTNpzoHIa
 q6EbFlIz2gpVWj/3K//p9A8o41RL/uLp7/QUlccyUPbdqZ4v3dIN3OcnnaMd6Tb3wE
 ExifIvNQ5ZSaQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] usb: ci_udc: ignore a completion on an empty queue
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Boerge Struempfel <bstruempfel@data-modul.com>
Cc: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
In-Reply-To: <20261203-bst-main-ci-udc-dequeue-flush-v1-1-7b3279b0a4f8@data-modul.com>
References: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
 <20261203-bst-main-ci-udc-dequeue-flush-v1-1-7b3279b0a4f8@data-modul.com>
Date: Fri, 11 Dec 2026 14:12:32 +0100
Message-Id: <179699475228.502074.4884534767992882883.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=818;
 i=mkorpershoek@kernel.org; h=from:subject:message-id;
 bh=v/8rI/+Prur9rms49/6oxvXYCnjXppn/nvV8dcI/PUI=;
 b=owEBbQGS/pANAwAKARkNHbRmThk1AcsmYgBrG/bEhWUyb4K104m7pqz1tkeG1WyNG9vViG10k
 Bwf91G0Fj6JATMEAAEKAB0WIQQu6UKnth9qvlMTrQAZDR20Zk4ZNQUCaxv2xAAKCRAZDR20Zk4Z
 NUy1B/sEmLBt8oGu3tS6nkpj1ptoR1LPcR2Yb06InzqLTnr6WsEYllz1xZRMZknMHOB2YsehAIM
 szGih0ArK/W14mx4C2mokOo2oc3ZJerY6k2cghx3eBA2H08X/hIvuJrQnUBk1NWPNrAYLO6ghUI
 u7ElG2z5avYSDOaziCunFSb0fIB0WweKHWDe4t9d12Dx2GGCIkj//syspNJYAVEQx7z4XGNWudo
 4Dx/oO0vlzrHg+6yw2i9t8whEhZgMIFNlEOKGT6vk77m0DnxYAwyNdLDp9QYVmUx04dsJZupQs8
 imEE6KhKkHrFOUQ9paEb9n1En5OfipE3gcBoz/lHmxABxkkK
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 09:54:27 +0100, Boerge Struempfel <bstruempfel@data-modul.com> wrote:
> handle_ep_complete() takes the first request of the endpoint's queue
> without checking that there is one. If a gadget driver dequeues the
> request the controller works on, the completion interrupt can still
> arrive afterwards. The list head is then taken for a request, and its
> garbage complete pointer is called.
> 
> This happens with the mass storage gadget (ums) when the host sends a
> Bulk-Only Mass Storage Reset: f_mass_storage dequeues its pending bulk
> requests, and U-Boot stops with a synchronous abort in
> handle_ep_complete(). Return early when the queue is empty.
> 
> [...]

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

-- 
Mattijs Korpershoek <mkorpershoek@kernel.org>

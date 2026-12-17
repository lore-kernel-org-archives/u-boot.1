Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0839C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Nd9oJ3MB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oR+5AI9B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D634860B49;
	Thu, 17 Dec 2026 08:23:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e13MRy56zYDd; Thu, 17 Dec 2026 08:23:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 17B5660B62
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495834;
	b=fcwhoibNy0mKZ2/0uw4kUmfk9qzrFeNycNjVMv/gQrwBlnELEIEThiRCmXN0ykGPSW0Q
	 qJ1WFmtNb+mdQVF8Usq1Plae5HqD1Ry06a0CiDehBbpUbnkn15ooHnUsNku3YpqMJs1KI
	 GyzQ9sQSWcRxhXg53/dcW+2nThGbvuSYoDt3NNxs2BFrE6qynrPvXxW0ncXzmVfkRXIBa
	 xeFZ5JONisskPqaaVd6yPuNG3XEV+Jlb1/OAh7f2+JPaEbJr0C94ifpq18eIocZjdGxgy
	 paksnRbfLXp8hrjWmcZvrm5Q0Puo9avTytYv6C5sWOQpOyXYg6w+TdPvYnVyWDVyp3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495834;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3iDxOCXM6ordI5i4veMv2yPcdJ7KV6kXju5EPPp6v+c=;
	b=AmqIbZjipAKwaw/9d83J1brct+/uZWvmWnPkCo47xGp/+Ozlm86PYqcdkJWs8eiELWET
	 wjm323A9+84OsOgQYX1cPq7md6d7wkt0oVhVAz2OsG4h5mOrPIOwSGSjnOE/qG0FgIpk8
	 cY8pTXA7GVVwUTgnnc3dlMbqS4WSVzUzs/1c/SJPxeuR9eyfZ+d5Rmn2GX72v1BX7OW2Q
	 lyqOCjczg5RWHKCxhmwelwO4M33yLZ3NVc974/WrbXuLx8zVQT3aI91gNNIwbe+EuyV7/
	 I+wYHZHP4Mb71ntu4hIhRis3lQFTiW6gipvmelst8Rblh+OmLbLrcq8xS6Gf+4tz2Zg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oR+5AI9B;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495834;
	bh=3iDxOCXM6ordI5i4veMv2yPcdJ7KV6kXju5EPPp6v+c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nd9oJ3MB5wujxjCJrSZ8R4AOxCPhGc8V4Dsjr7OknxgKifpz6bkbapONlthHf7HVb
	 hRRL48IO+HQVIO1iUUWWO57mhp2eQ4lrxQDebeKaXj0/ydV1ZghII/MOXOmV8ve0Lq
	 A3fyAsupHDYeChyAtxMmQwBMxl8211+D2x3qWRUo1vwutgfmgGkrQNhd2Y/UEV/5iO
	 iAiMTV1O3RXFJe6XpRFNieOvpIhqqucnIaAnbLeFFzwNesnCw4daLMrQR6X3wKldq4
	 gvBoDrqeYVor9mSlbJpxAIVAT6Xgzc8zGF+kz8tnqZXPwvBvFYZJzNjL09Ot9O718p
	 rM7ByxZwTZnhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17B5660B62;
	Thu, 17 Dec 2026 08:23:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AB671F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9CC1060B62
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B_hmTK8965sa for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:23:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED33260B49
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=oR+5AI9B
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ED33260B49
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ACB17611C8;
 Thu, 17 Dec 2026 08:23:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5FE81F01564;
 Thu, 17 Dec 2026 08:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495830;
 bh=3iDxOCXM6ordI5i4veMv2yPcdJ7KV6kXju5EPPp6v+c=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=oR+5AI9Bh6JQzKjRbdYk1ow4PPor64OE/KwWuY9LGr5IZVda6mZCUCbVDSEiCR3ns
 pqMYpQ3ZginkuMZqE9cQq20Ak3WqmcFVKek8BdR2kzcAOxG2BFsi4s2RKddnTtSkLV
 khu4GYWx/zTbNYXjr1hvEjuult15ecIH08S6YFuS8Kp6tvgz0lxCccafAYhbZiDmqU
 sM1+DGVOnC923oRSTdfkevZoBPavIJboIn5bbhg1sdN6jkGRIKql6Oal206zoVP0J+
 mPngZDT+h12/F90bn6VcJqit++DiTV2BWcFTVP9k8Q0bghglR1nzHqBctkgupnj9CW
 uoNJZN64jO5tw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/6] soc: qcom: add the GLINK RPM transport
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
In-Reply-To: <20261214-qcom-rpm-glink-v3-3-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
 <20261214-qcom-rpm-glink-v3-3-30ae1820a81f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:53:30 +0530
Message-Id: <179749581016.26825.11376209224967608416.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=970;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=hrq43tw3upV24lW5Jl4dj4n1v6zuGz9e+WiHJL3bbq8=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV53A0bvrRalFRx3b1zyqFesaFKQETE71cPU7sSFBOu
 zHf6MTXjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIQ0dGhgbH11Fbr5nEz9u2
 c7PtottL+OLYInZtT/S5bLWY+9MGF35GhvN6lqrJsj+msNTOtfqvaDcjfzprufABrct5x6I//Lw
 lxgMA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The RPM of MSM8996 and later SoCs without RPMh is reached over GLINK,
> on two FIFOs in the RPM message RAM and the APCS IPC doorbell. Add this
> transport as the driver of the "qcom,glink-rpm" edge.
> 
> The services on a remote processor are children of its edge. Give the
> edge a small set of operations (open a channel, send, receive) that
> their drivers use, so they do not depend on the transport: the same
> services sit on an SMD edge on older SoCs.
> 
> The link is brought up when a channel is first opened. Before the OS
> boots it is handed back: the RPM is asked over its glink_ssr channel
> to clean up, which resets the link, so that the kernel sees the RPM
> announce its channels again.
> 
> Based on the Linux qcom_glink_rpm and qcom_glink_ssr drivers.
> 
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>

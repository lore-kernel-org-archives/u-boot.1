Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580D6606A688
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XVPtmaem;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=q/5qyU6O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3270640652;
	Tue, 15 Dec 2026 00:45:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qJKMJ9W1fFLg; Tue, 15 Dec 2026 00:45:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7165B40759
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295530;
	b=F8g7Az2vd4+E9Vr8DnjKT2w6G1fL3XsWFl7207vjXTomGtZWnHg1cUe0kzoSNfU73oVZ
	 ALDXkLKCEIjmWMPFOgGuxzvKzBQzVDo2zFQ6oclc5+2dHe53a9BW72lBWMixVvVeOU4pj
	 T/SsIU3fcm1IBisMMHe/FxFuKaJJtE4vVZH336q8/Pd2eLAAdLYDxjLNqy+08lLQIN39I
	 iUdf4aMytkltx7Ql1pmyFOHPM+djSGoGzmtw1UZ7+eUZOzpxh/1mu8KCfX065yKYQRa5g
	 80u8oL72YSlIZ+/SDaCRJKg0qPWS3GjigdNb7WPaOeQU0EtWbdPClR+QkjTJPmAPgJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=M46zOzAjV6UtTB/TLq18wTlrzUAS0UZE4oHwfUH8pI0=;
	b=aD/wr/qlSz3OizcvzITp88u73ZekcLCoJdTcQ8QmkLb+yD/Ag7rsMD9sTddxL1QyoLpx
	 Czw5i6R8jFuixjnXkxVCvsPP8ky0UrjEKVlRQO7m7W9tYuMxEws0zXzwtvCzkWa8bwSTD
	 dbundUME+Cq400kSdi4GrQNGMO/o6S9TqPZsaeCB9vk0k7pOh+IuTw6dvD0YPu4Z6H5p2
	 /YBH9FIKhNibBZpAel6y1Dxw8g/Nfr7Ujol6ocQDdWlfSu6+fD1rRjzT818DF6J0It82K
	 1/N+qD6LDouM2VMmaqZzx6CD1VQla1M0QmoZL0pcH6VpPsCKpBN78LN+t2X9X+Elq0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295530;
	bh=M46zOzAjV6UtTB/TLq18wTlrzUAS0UZE4oHwfUH8pI0=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XVPtmaemI8A8Oa640vzTp4UWx1nRWB8M9DRVIE8EzLf3wOm734uWSy2iDBfW8IuXN
	 Ib+fGU9OgpF1P4i842eifn3MiZLhd9su2oKdhO3mxNBDILc/Gda3Fk8EUldMyfPnFL
	 fk350jGEjshJ9JoNstk7ojxDdBWG+KjcjRUIE5I/cwDDxMh3/7iFxbkaA8q2yghT3Y
	 uJXMFNvGNLilzzNDpJ3+PYFLS6YvOLk+RlF1CIPiQSoDnkT0ki8j7y9l9sUUvlF8Kk
	 YxeVawHhnp5VUP5GRzvotZRXS/ZVTIByr27Sihv1C6VFZF5wgQzSWTsps7Nfx8B8GJ
	 ziaiUQnhd65Hg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7165B40759;
	Tue, 15 Dec 2026 00:45:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 40D5025C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:25:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 26402400E9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:25:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JtZlNfaezmcH for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:25:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 53A3640068
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.9.210.45
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.9.210.45;
 helo=mail-06.mail-europe.com; envelope-from=petr.hodina@protonmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=protonmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=protonmail.com header.i=@protonmail.com
 header.a=rsa-sha256 header.s=protonmail3 header.b=q/5qyU6O
Received: from mail-06.mail-europe.com (mail-06.mail-europe.com [85.9.210.45])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 53A3640068
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797294307; x=1797553507;
 bh=M46zOzAjV6UtTB/TLq18wTlrzUAS0UZE4oHwfUH8pI0=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=q/5qyU6OgdTOFMw08I7yMqmSdFJtQpi+p1P4uxwXQOTL7BYsVpWD21XAbIKh/73cD
 8ObNx2wHY6X8llFPsKyE0gCDtgUbjewcK6XdEi798e6eDgeI/QzaVD0BmeJFylWFDD
 4mGPQZuYFnCnrRjmi6nY5wtoOaTpKHTrGC3StknkNLR8IXePjs+pD8qYm8FoQDNQr2
 Mt3C7DO+QXVZGM7p33GzopkhiPTSVVBvbXkiTGsALpu0jQEKCEVTSXwoC3Zzq62g+C
 9ggmr/r2eCMCqzU9MOrAS8h3ChNOmEtcPPRaCKNgG9SFR+OOvM0HBsG250hC/w9I4B
 d4mxOOK+5QGoQ==
Date: Tue, 15 Dec 2026 00:25:01 +0000
To: Sumit Garg <sumit.garg@kernel.org>
From: phodina <petr.hodina@protonmail.com>
Cc: u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 David Heidelberg <david@ixit.cz>,
 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, Peng Fan <peng.fan@nxp.com>,
 Yao Zi <me@ziyao.cc>, Patrice Chotard <patrice.chotard@foss.st.com>
Subject: Re: [PATCH] spmi: msm: bound the CMD_DONE poll with a timeout
Message-ID: <lLefhoKQTDqC3jauDvqmrIVHnUwrTJF8ZV9pQgCOZcyAeWRCf9IlAMzeF_C7xISx60U8E2WuRjp_bubE5pizhK0vqo0rPRAzr7S8PwlNM_0=@protonmail.com>
In-Reply-To: <179484681065.21534.2437527009720707320.b4-reply@b4>
References: <20261002-b4-qcom-spmi-v1-1-33fbd16ee559@protonmail.com>
 <179484681065.21534.2437527009720707320.b4-reply@b4>
Feedback-ID: 23468634:user:proton
X-Pm-Message-ID: 740a7e9f794c2ff203fa56aa37c9a1c88e8f7ef0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 00:45:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, November 16th, 2026 at 5:33 PM, Sumit Garg <sumit.garg@kernel.or=
g> wrote:

> On 2026-10-02 23:36 +0200, Petr Hodina wrote:
> > msm_spmi_write()/msm_spmi_read() busy-wait in inifinte loop.
> > Bound the wait with readl_poll_timeout() and return -ETIMEDOUT on
> > failure when the PMIC peripheral does not respond.
> >
> > Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
> > ---
> > Tested on Xiaomi Pad 5 (nabu) hardware: pm8150l's WLED node
> > on usid 5 never returns CMD_DONE.
> >
> > msm_spmi_write()/msm_spmi_read() busy-wait on CMD_DONE with no
> > timeout. Therefore one unresponsive PMIC peripheral hangs boot
> > indefinitely.
> >
> > Bound the wait with readl_poll_timeout() so DM can fail that one
> > device's probe instead of halting the whole boot.
> > ---
> >  drivers/spmi/spmi-msm.c | 18 +++++++++++-------
> >  1 file changed, 11 insertions(+), 7 deletions(-)
> >
>
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> Casey, Tom,
>
> Can this fix be pulled in for main branch?
>
> -Sumit
>

Hi Casey and Tom,

this has Reviewed-by from Abel, Aswin and Sumit now. Could it be picked    =
                                                                           =
                                                                           =
                                                                           =
                                     =20
up for the next merge window?

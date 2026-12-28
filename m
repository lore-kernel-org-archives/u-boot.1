Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F2F606A682
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 19:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lcFfujYn;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=lDkEogJJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8EBA860674;
	Mon, 28 Dec 2026 19:40:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3G6eb-PZyU5W; Mon, 28 Dec 2026 19:40:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4CA056061E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798486809;
	b=dakejQNvehVLd7sQI9yVrmTirEevPrWlI3R/rfOJuSJiMSGVNP+Fn/r78Svlyevhas73
	 JX8hXTiAsQKVXcX7pVRRmhI2LtUNe3904DdQlZppyO6hqjXVWNK4IEVPncP/fFyPMI6r+
	 4O3j3SawSlvcez6CkpXqaFCrjolf1czO5CnD3uR1R70DZUgkG29m2dwUTTY9vP0KKftxQ
	 RAw8wo0zh4IVWPVp0pAFWVfHj74IfSd9IFenemWQ1p7nL5FJi2AJa1uwiXrs9fShuR23r
	 Nc/Iz7JFTi/TXiHennQD39ILqDhLNKCoCKIoxY3kLKRNK8vmiQRiG24Bhceyls6QcQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798486809;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gFOxPe2+qKDdI8XC8IBKXvlcHOCIsSMujyqwSTLSsYU=;
	b=sYAn9uJ4gQcUUjHaZMrw/mqP3GzBVTPZndZql1prKHW3c2T4JdxD5t+OR9ZKtpGiKj/g
	 kxlVhqp9xfX+9WOw8hGJvEwFR1MhFow6BXENRZibvv+oeHxTwenm7zhc+tkuV6WfYxjGq
	 ifl11IYi3q4gCVLPeV0mzZWdxEn+hiZhFUhgtqp+aHmwYqp94+jhuFjUIzSXZtg2S2A3p
	 hOmqtgywmFDShNFZgZIdrwPFHd9t11b3AmmpA8wpMpOCvaEACY9xfEs194+7BOjP/VsRY
	 VM7RUvop2TPcrwgY8R363/4kNpYG4JFWlvH4wmBx3bh1q+srvIqXLgcQx/2RH7exGuQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798486809;
	bh=gFOxPe2+qKDdI8XC8IBKXvlcHOCIsSMujyqwSTLSsYU=;
	h=Date:From:To:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lcFfujYnS8QQC3tsss4jgKoBXVXFnqA0HR2khg1n8ATZvNnc12WZqWJW23wqwrSrZ
	 7mdPDsKKjDtXflVvxpJy186JSQszyRvKqkelfQx2Hb/TZXDKJJpKAvkmm+Gv0ow8uB
	 kti36axV/43FCbUKamTxLliDTp7z8CSruyqlj+efGu9sDdWsTenHoi9TUuOKOSvtNx
	 S3wDtx34N0FoRjezVQPFF8yJa7kcbiaZyNvHNA7s+BA1k7EfYMZPWgyyUnS9Hs9mBw
	 zHL1U4NKeGRaJMBZCVpvFwUM1HUsDRAovTbNQl3F4hidgKicKHtFv4ZpSL41WJMAWa
	 qMxZ4yj8L9oCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CA056061E;
	Mon, 28 Dec 2026 19:40:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CF9791A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:40:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B4DB04010B
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:40:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R6DLNqhXyZEb for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 19:40:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 194EA400A2
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.227.17.20
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=lDkEogJJ
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 194EA400A2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 19:40:02 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798486800; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:tnwL6DzOoroOCTVrSd5nzJqeuBiC
 xXxkRHu+wIm4K7fZJkxkqr3iYM1eK3m9S5VJspfUFJoNLctWpW4Tq+zYIAsePXnRH/RwS93rNfc
 w/o+BTNjb/q0g7Nb2HKoO6DMKoO9aERn0ksX/xzuvgMSkLLjuWrD+0gl/QYMSQo+E6j+YYmM1fV
 g/mQocW3bN1MJ16jDu+rnrrE6zLtjF0PvjuODROznYgNeOp510sg5tzRHmR5Qsn6Oe4V0bjLeK3
 ZENJTWhfHWz6WgTk/iVdYPpvicFoeLegqYNHPUay8bYlJ/H206AIt8bFCoDoLBRELNGaZWSeUr0
 WgEqwYOu9G7qow==;
Message-Instance: m=1; h=sha256: oK1IM5U5cAMZHRuR9BQ3EbSInOzikRML32M9xtJOmuE=:
 cdI4uLhwJ4EN2M2RjA6lTVlm0PIWCS18bbZJwL5p1lw=, sha512:
 UqCDJCrMBwsVdcnQgJ/oqCQyROBobMUe/0o3FK2NEBjaHyrVscxViL38I9ax6HvABmvhOlWG3AZ6dWNwR7NIEQ==:
 2yiuS+0VqBWYHu1MIQ+aCsYOVbm4ZqaTClkaxEa4EM/x4g6kG6qPIY4pWb5vrC+DYrbf6QwDuMj7QkRpjEBQbw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798486753; x=1799091553; i=xypron.glpk@gmx.de;
 bh=gFOxPe2+qKDdI8XC8IBKXvlcHOCIsSMujyqwSTLSsYU=;
 h=X-UI-Sender-Class:Date:From:To:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=lDkEogJJ5bCKaGJ3wQuiLuOGNTa0S4XqwlomjToKny0Adj+D9AUpxmfQ3QjyixmH
 P4EuKqilPaGpBGw/CHVC0oybM6WUN73aPL+mhm+ukUEvoCkRv813e/6y0gX9agxNa
 Jr12WMFl9cXPXd3H4ml8PEPgBRxVmzSsTzvoA/wSXH8SUqdMXfkX5zX9bu+ATlFlR
 Y9AmZ/IQT4VS47ZinjeaRLFicWkK5SQEbcWEwAWrM3BJIhx4pf0bit8ApX8lFuHkr
 i1rgLmxt1ScOh+dEa8Ljta8nBRofomrb2JZuynbeLi48SbNi0Yz4ypcKroknRqTII
 WU4FnQb7UxLNRTwNjw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MaJ3t-1xo3y13hzR-00XUhR; Mon, 28
 Dec 2026 20:39:13 +0100
Date: Mon, 28 Dec 2026 20:39:05 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Golle <daniel@makrotopia.org>, Tom Rini <trini@konsulko.com>,
 Sam Shih <sam.shih@mediatek.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>, David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>, u-boot@lists.u-boot-project.org, 
 openwrt-devel@lists.openwrt.org
Subject: Re: [PATCH v2 6/7] doc: bootstd: Describe the OpenWrt bootmeth
User-Agent: Thunderbird for Android
In-Reply-To: <4be5ef4225b880b8755a857714bba41999b90ab6.1798086514.git.daniel@makrotopia.org>
References: <cover.1798086514.git.daniel@makrotopia.org>
 <4be5ef4225b880b8755a857714bba41999b90ab6.1798086514.git.daniel@makrotopia.org>
Message-ID: <F767CEC7-9377-4A0D-B8FD-B28C68798AB8@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:UxMrgF8hzGva/VBCBSqqDwEdQZjwMu1UloUiMomteTwOA7bf0pA
 SZXb7FwBg2puyani/dHjbbX/jZFIZPeYXw5xSLaw6mCXi9uYMvp2jGNvXCB3oiC6e4+CpwA
 we2yBL3kB4EZuR6xPPe5faxs4o08lpi0EnH1bWpnFOPnW9hA+FsIAit8VazOyWkE36QOd/o
 YJjerLHB2P7SAQ0RVVonw==
UI-OutboundReport: notjunk:1;M01:P0:ZeVOC+USHxw=;r12XZeU0w5yEfxRgrcLwY9sMln0
 A7u3mCqDHPd2Ugi6LSzO+HCCUNiT5F99j/VZ4mRMfBuPSdAQkF0+aCDhFkQTDeK9na5fS+0sy
 PdqCvqa8okZ1ujOABMTvkVgd7C2cuKGI2lQ9ODqQZHSip1hBMCXaCUh6gC1HLpZNTe83aql4O
 70vvpyqRa6LyrvtcFzsW+URMvMx8MaxzAmIkf7fSKAiWTih3a06SFn7/YrtYKO9GlzL7NCsYV
 gpsVECUV7k6dlBEg/DnlmcbQCqAbXEmNc9NeQVcmq1vnq96vxGzwXhx/bIMMyQbgAP5/gHlQk
 L0WcMl9y/AHZJRbghBQJb/g0PfKJZBIX884S3vJHtEI/NPcKPRc70Yu0t/TDzXdhtQfsWox+0
 aRxeU4m7png7NZiSbPS3RkdRzP4SkizI8sKBQj/20OwJWpjpICKGIMQ7zo0dC5L32ecUBLu/Y
 LuetgIcBUQ6LUXag77PfPjEsnHFwowqWTLUeNmgAC9Ed7o3TFYLPwaZV+mtVMBnB9/pdWKPA2
 /PFbNe55AmPQegoZH5d/Q74PrjuNaxtZBJrkCwGzwcjfNRmSyafYC63K/xen8O/hbTYtjzxGM
 gu9k8AUKnM5Br5wIqISlXGpq8GlF18oU26550fcW345rYUv1PfMfBwJe13Mm2AXOajxG3HVcN
 mwldnnW6Ux2YzFVlYT8Y1+6c9X7b9EIrazow4G5aozT6MNNyuCJwyLaXYQdsQSH04mNHckP6N
 Pgmr7XjlgXQH0Gez2PI7ioOsx3phbPTLFdLJTI1krKfBWqeWB/yh41ZWig31JxqLF0h7vxf23
 IT0eKAGU4pn7oUkxI3ZkJRsZvaEezrnsp77VYDCiTCrjgWsrfZr6UK9noHOWP98liz+3w+1cH
 sfafq+mO1NhqCAlYR7xEUU7fiXRbCz2Z100ggmfQKXnaX63DVzGoh3THOeFKa9721p8sVbmQQ
 RTOKsVrNj+Ye6j6nG+bKjq2oZA1FB43R2KI4b275ZHfNQTdCcvs32Ad4JliLx0K9DZvodGl0E
 MixJHVTHPFK+0itML3jWS56Azh0CYDprw+3tndZayC3Ayjd/hTdwSZHfSlHJfK1hxssNddNW7
 Xe4VpYwXv4p6kedmlpiXfknbuV5/XZVY9SACYN3yP3UkqK5dGwmZ6zWl77LgU2tJQc9Rof49b
 F0N7bGwJRxMlv65w4eDqRk/kb6zq7TaRUI/9du7PBo5aTXApAWkIj2JwQBiQsesqlxujNe424
 jP8eUiW7+en3opx+vRyb2rPzgL8z+2z4Zo/UZ7shSIjplz3jbmA0iw96iE1tT/gjd637iUmKb
 22epofOMjQ0Yji6jNmWxq66Z/JiR6XtAH2tzg6HSK23mDigEPM/Am3hhiuCG3AkVNBU9duDl0
 b3Zn4NwKfe4nMfjp2HxhdbK/Vu2XT0BMTXE3KIGafcuH+TZwvBKUSBxfGPqG2/ZXCG7tXMsqX
 +93UJUKcI4lJFLjMPNGzsodaY10b8AcwXs24Ij5TLA6BQ0se4Wb0AuRo8z7u8nk224SXF76m2
 LOMr82CfLR4AWjxPMGkf9lnDM0AxfWsKxyCXY/nfnF0CQnD8WpyxJ1kLGRLORlqw0EO1ZNXa2
 3CRrxMECsRWm3g0qC+Ir9yHJl4kv6j5ct8QQVKuDgwjw2BIxL4rsC4hUMmqLwKxmMRXBHrmtF
 Ac2xksTYwn+SHGtyGRoc2xulzBg+XhZ3Vfmqrvh5XD/4KV4BaoRKwfLQXDxHcecggo2A3zMZY
 i5vjNrVvWb/07lOswCCc1hNC+EUSTULKX+yPqQ2Y/N/mocomy3B/7IPTjsQbVGAp4OfH2QcB0
 XsUm5laLTHDXMLBnx4HJN9dyrJQhlyR0IyqReEyKxJdcqu0heXAlC8LaFH40I+TyAApbD67BI
 BY8eTQIF28p5y4B+R9OQ8mZmJ6H1n2qAVO85mm0KOy6mkhL7hYdg9OaEn3ZcenY80L1TtMBXE
 kJnI/VLPdu9uR60Xbvo8REaYxP9Ynn0LWQWzLxYMwRdVufHwyD86mmE1TnrT2Eu/GezI/qPQ3
 VTcKoKz7Gr+YHLOmF46l2g6CZq0+dW/0QSrpTZX9pVBmZIzkWbwkT+n1bNBDwwXZ+rt+oerJL
 pnTIN1e+MLMPt10ilokovmCHLXuW5VfhtJSdiAcm5+Rr+LomZgnUnF0THCX/jwuW1Nh2RT2yX
 K6ntg0t8SNM9FMWItCaQlgPATUCgvGtoi7T3e9p0H6PXeDGQMkIFbGP25v5t33I531IpGRxhY
 Pu7mZmxCqS35HgnWFPSeyota35EZj0O8V/8dmdLNqML5etuzjCV9YDpn5dal4aF6ngh6PeZKZ
 dSepNaNMlqmia5UsMK86hiW/ud0SzvVczM5MElnkamoKJ5lgxwWmFlGX9Txf9A2facIpfWIY4
 gKCQZsnBMehokYP80gOvRdki9zz3aJPoFvDRc4EpQigg1eoIwwun45BLuOf9wQudmPogwG/Vq
 7R4rZU3Cu+r5gfu46zGYS07sDe09cZV/XKbx1A+ATE1g1pvrgideofJ00fIndpMyVVdEVO3iu
 0csAqYiIaC/9xh3OcpFIoBtT06BpIE3gbf3ZEmUaLvsfKbNWHp7tcIsUqTYrsgRyVW6MTN+Rp
 y30qvpkRm9aA88MEwrHuqy4zgu5Yw7olsbwH0c8W3ksWwZvO1Pf+1eJ9m8+M+XVZs6B3hryz8
 yqyFd+dO0PN4V02/pxWs0Fwgdvahayi3efGqO+ePof6eYZaAY1AnBJuIGZqofvuo65teGJcMW
 pzZtiR4X7iV9Wyo9VEh7hNdYBNWbwck83mrTvEvuyOCstJP9auvC7beDB1OqVO4zo/9a+Rvij
 PCz9B0ANzD50oA2RnElhzqRTfkoypFPBWLI/PjPR7gkboYT++EOfBvPtx3nvhLv7sLnIOLeUT
 4nD6oOREwBsB/x+xBz2wTuniVqLZ75/+hMPsElJn2IUpTDCKfF8M44b6uctGlRIBCNUo1NO0y
 3O53Mp95uOwQsz4kS2KFcba9oJ2GhAcSeW9/G5a4cg+2nw0UeMNaoAtmqlbLz3a27cUXJ2wVn
 zi3qGx22csS6Nhyi0XGSXKQKd/xItF5L6YfhJ2TxsrpibJmctJpx+GeeeHrgKLPwrF2Ur7UxD
 AUiSyLDEPi45pJ/u9ouU5fAsclJugXokbg6ZRn+j/wZJ/QZJRgoX6+b5bod8ePbzwIPIVIfXE
 e2oM11Ye6wsDRW4v/80OFu3qZ0gPVS5s9KW7DfFL43an9qvq4YRg6m3K/ROMHoDlQF1G16NBu
 oEpf+F1GfrIy2ScYS3Si6/5h6RTNlMzQY0u6jjQ9ZOQIHkhzhyOsVgZFZ4rzjhAZu5Z2AnmSN
 QpWVcR3uJ3WkSrr5CK22YaKHivdTUXq9QtX6iaAwOc3yP1BqqQnrB/RsvDc3ABaS2YNqVc5Hq
 eY/3C6F5vfKoN7kxaar/5rqoLfY34sTA/tOTlnR+REIpGCckr8KOXMux1k3SImZKeYqTlrHJy
 C0hFttseeuHZ1kg9zBh09OZf+iobhQrsx58E3jq1oFafhzeWXfBTCKjriCdILagwuV65vYZ4P
 ROA39Twi4/DrAOx+2UEAsOirTX6SB7BVtJ/f+OMb9bfH5ljlyaJMROS5oOlHFoTFrarYmfViV
 Ts4E8UJ4UN9f0ZvVwT/dERgfVZa73OumSlzioGWIxZDTQz03Uomf2FFK8uKLUQU2qxZrxksgZ
 gbFQ7iu3KtNMUbDh7Ll+5t9POu/hMxxaP997HZRJneaVk+ohaZ/mlq41BBsuamMwlTELXutON
 f2F6cfLebablvFNeilHHC4ypSGx8hbkv3CAY22BKkDrL4XydwuxyuZk/a/s50LVccHDv8Ry5K
 nXwaaIXerv508rKiDbfRoCalbBEatVBw5wdDQBcTj/3nYut+s8MAeFa7g8Oj8rDs2tJrQm1/l
 XhNZ0iy9UD5JCQEWJi61K2uBt4tdc0uY6wS6+yKHecgpzm0PEuucZM9sIWtJyeJVWKge6iQQW
 QQMkLM+xmnugLvwwVP0GiGYkg7597bXedFj1wse2CeOLhoA0WJMdtjPaBCttww39JDwWelrFI
 he/+ENFqR6d/kS9aRK+ucqKKleunrPAkTy4m7JqI1WjmQZOLYjzSrobjmC2viWV3OtUnmEWr1
 Y1aS0cxLZ1uEJikzklAvEDhrTggbvvaHON8EAJzi8sgmUoREdssu9lSt/TuzjuGk26vkOTB7N
 xM6jQ2wCz2CpxnRG7dwCmccZ3jlK7imXFX1e5P2K1NGz+6kP07VW1x843B4qoreEl4WePIHQ1
 daGNi9nDCTxsI9AUy8GSW13LSGSeJVRnDIVTYrqP6GF5LbFNeK6UP/tVuERlraPMFHnguvbY8
 8PeSv1elgNyUqHgZSYQhXEwqOV3ge3g0tS0JxJAUM6IDLbL8LpdB3dnNSQBxFueL0OAIu2D83
 1i1my4ZZ8dD+FO26LyhrjOM+Q9flTv9kUdc7AimP+MwcuZQjQk4RD2ZVq9ZxvpaEeB0+Zcgzr
 zeKDr2+7VJEZdnY1xhY2Dw1lmd9rbUs5b5+Z4BtX+c3PxC1qCWcOr8SLRxHN/v05XH/LeQXlt
 PT0n2tbtRFJGDJfwqUPisysFUrIuizFgrDkd1pjB59ykGDNj6RV/ISO9IdJ9CFJrzB4lmY0oS
 8Q/48/9ddFOeXvNrdTtQ0SpNvgFYSihpTSbGA/+LHqiUtIDyMbB3KmLNhqUzx6y/cV6fycEAQ
 SdkIuDnWLeJdKvvUhD4tvkQjwwXEM4Z0BPloQxzR29gBzxce/HPLWMMUHw/z3JxyK6/iMHOLs
 2/jdFXwxOtFBveVd+/sG8VVrt2q7pgNFijPsbRjwz1LCFIrOvyQgJa1oc3T2inqmttUYM9wUN
 xyI53UwBMrlHIuDI7VazQ7PcW5VJztDn2we0M/8GDdDp0dR78NKOAc3nHIoqHUDKQw/IGsCXV
 Dq24v1y0IgmrDDrsdoWbWoEW5ixnZZvIOkVSkVRiHcIwLIEyEpwvEVDHhIpMenBrNpZ7JFxJH
 y/SIlBG6UruFCv9v9t2OzTddEGxoLKKwwOcuQEZJclHkWybha8vx27BVwwGvXv6x/M7tPOv+7
 yTUDHvgWdFCdO3B6nnus64vv8jZ6PpIxJvt/k8kTZcyQZD6OnLDxHWCEs8LCQynjXoPimpB/s
 TSxbbktpBhLAD1Vwhpejycm7jXZWgglsADn6VX4/GC7m3U3peCTPN+ZDPIcl2xUCp41mo0B+D
 W1Nv76Wbm2WJNmBe6FqpcbodPjOPIWFOg9Vbi/wOfit81+gINHphculufzo82nVapfBhD62P6
 Z/odzuIJMWCl51VAdaaOwl9Tl/Nm8Df/rmXDWJDGR3RKPxg6/oANEDXd5UBZNEl8Onii/NLlv
 x8XRTxOMojrd2VFllnaGwYmaJW5NPCtSUM7+Y5OPdllcd0Id6p3wxU6NJ98CuAPbxC16dIKMJ
 CtYLwN80QMwMnihEC37r45UeyOG7TGgKD45W4ZRZw0IYoddD9jziWQoczqFyXj28C/+BOFy5r
 oE3SzzfRZE03SPjud9LmYnMhl7CmhXxbBy1bGHF+GWPygy8b0x8Wy91slv54NghNdWDMoOI4x
 rv6Lv8fDKacANtTv8BeC5Vxx0uTku3NcUJ2gup6jgXjjdhB7Ip9lyV+YawgTnPdY6VZ7dJd1j
 atgXXlhwcmJVs31QmpQZklAyEYTN1tIWLI7xrsJmQg+wn/WcNe498Go1wuAqH59wdB3Udaij3
 2SsAlkrTckOQ7MVfWccyF172PDExmW8NNHVgmcU1RtymtoHOxNzrJVMj71o63AA2UwR/6cffp
 LFwtxDA/tHQDknLIllWazuumiFGt3DlHdNGW2M6IGPoVQSyaGuJFalrt/1yXLHOvOPuJJuxNz
 tWjSs3SiPA/hAuV6IKxvf1e2/fdbTfu6V7fvOYf97EB2Z+WUtKYTLuLnCQf7vV7TgPSgiOUm0
 ZLl1ZJKTFLqVESl1DxvZLCbDeYdez8iQZIPLmfV30YBfk/qUkqkemFyzG5Dz9bd8+dloDpZYi
 Q34pI3HyxTJatyUVBXW/bluetqCm3IWrWafY5SiLOfLCebcO6x4LA1ojKmVQbndokQf3VofMa
 K7tG6YeV3dEpvExuYh7TVpPoWZm3lua752ywpimh6I5WYAhWp6ANgDrUwnYSBt3bCzLEKot31
 Yqqk9KMkkFMi4p7iZFLS2ukylTlc7sGLhiGmMdU6SKm6ViRrQw7tBGLg0PDHDejRwZgMAeeDl
 U4nNsU0zU9Q37H/afczcTi0elQhRzIxXkhV9VlZ5Rq6nS/NX6FvhF1hLL+b9Av9Y/54HrFGOb
 VN1VcY9GHpIk1PcKhPlsgw40+nuXe6fbFYuk1pG26IqHI3POXQR/74kFhbXJPbazyZGH4AZ9Y
 X8u5q8Vo4+ei1AqalnasnAvuSfePjNUa+NYGEW0fZFVpvNwEytYb6vDjkCY+E2zizs/gn0uTR
 3PAT+jANL+IJqRPbyekcifMU2Cu7UjQD6h9YREnCAgpUQSBRxkiKA/xrXVTpRV19BhJR95BMR
 diu/fvuQ8MkWGi9Lm++Puo7iZ7sGrALPwblhi2pZC/MKw6umtJtf91YTfTWhMe/JhvhAXE8Sw
 lBNq7BFK+KOKR2qZWZEj8b+JmqDlQ5t5mZCU1QM3km1ld6EVk4/eu0jVBQFwvfBlVID00Na2Q
 dxrz9I/Z62kWMBxrgAhxWp65I1cXpKenOLsiVM6IhupP/JqmvlpOZzm0c50WTGYPFUsHUTIWM
 MGqkEudYivCJJ63y5QLvRa0VsNixJ/lOJ1Li2WuNSp10D45wGu1Yso4s5yAkRj10SuL9YZ5jE
 6thYQooTREOXqD6ECcIh7ZdZYRjB7SRNe8NtvEZi/JjGqjCrQ9SllHBeFQZYZhRUKFJLbeaF9
 M0QXuO4k4VCrAH6CWR5qTG2eTfD17OF4Qr7Yi4SV5/3VQdiI0+Ck0T3uMcNPQV80RQs7Lzb5v
 /zuAUX/J0wxWKV+6OogIUBnpXcwxNK0MtBHG6sO0lxy1Q5CPDeDzcErThxQ04AMos6cmk3WQi
 z52Tj9aAvahiQnbVLmXHtWAeAtDYGKJfpYCEFwFe3lmB7jtjrPDmHCJho0NB23HuXqxHzK/m7
 yjTfoSzkPbOvTHmY/Ryv8NCnLfX3kBdYI0ymG0tNdvA8KUAaWCKfp4EMKpev7BRCkKz5627fT
 /KZRgM+ZrGAw+My+K8zaDkOe/ybV5/uXbRSlZEa5kMflf36HzUqjoDY5W4t63NsdlkhsiEfYl
 zl6UiXR3cEshYtAeSplkzD8XWapa5W7vMfZVwpnLCXH8I1AZ+NyGywJyFg+kOFTFVu96mseSV
 GAiCwD725SiLkSHfG+G5fHMnih6NtHT0aMigZjIAKL+8MB1hzU+Zz8nN6IiWOuIDqVZGII0eM
 LvoFVxNsGwDZM+3FjGdGbmVdDFxA5wezVAoZA==
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 28=2E Dezember 2026 19:55:34 MEZ schrieb Daniel Golle <daniel@makrotopia=
=2Eorg>:
>Document what an OpenWrt image looks like, how the bootmeth finds one,
>which configuration it boots and how it sets the root device on the
>kernel command line=2E Link the page from the bootstd index and overview,
>and from the imagemap documentation, which names the bootmeth as its
>user=2E
>
>Signed-off-by: Daniel Golle <daniel@makrotopia=2Eorg>
>---
>v2: no changes
>
> MAINTAINERS                      |  1 +
> doc/develop/bootstd/index=2Erst    |  1 +
> doc/develop/bootstd/openwrt=2Erst  | 83 ++++++++++++++++++++++++++++++++
> doc/develop/bootstd/overview=2Erst |  1 +
> doc/develop/imagemap=2Erst         |  5 +-
> 5 files changed, 88 insertions(+), 3 deletions(-)
> create mode 100644 doc/develop/bootstd/openwrt=2Erst
>
>diff --git a/MAINTAINERS b/MAINTAINERS
>index 3e8c2fa09a7=2E=2E9588308ea01 100644
>--- a/MAINTAINERS
>+++ b/MAINTAINERS
>@@ -881,6 +881,7 @@ M:	Daniel Golle <daniel@makrotopia=2Eorg>
> L:	openwrt-devel@lists=2Eopenwrt=2Eorg
> S:	Maintained
> F:	boot/bootmeth_openwrt=2Ec
>+F:	doc/develop/bootstd/openwrt=2Erst
>=20
> BTRFS
> M:	Marek Beh=C3=BAn <kabel@kernel=2Eorg>
>diff --git a/doc/develop/bootstd/index=2Erst b/doc/develop/bootstd/index=
=2Erst
>index 9271b5eef14=2E=2E498f8b50e69 100644
>--- a/doc/develop/bootstd/index=2Erst
>+++ b/doc/develop/bootstd/index=2Erst
>@@ -13,6 +13,7 @@ Standard Boot
>    qfw
>    android
>    cros
>+   openwrt
>    rauc
>    script
>    sandbox
>diff --git a/doc/develop/bootstd/openwrt=2Erst b/doc/develop/bootstd/open=
wrt=2Erst
>new file mode 100644
>index 00000000000=2E=2E60cd91096db
>--- /dev/null
>+++ b/doc/develop/bootstd/openwrt=2Erst
>@@ -0,0 +1,83 @@
>+=2E=2E SPDX-License-Identifier: GPL-2=2E0+:
>+
>+OpenWrt Bootmeth
>+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>+
>+This bootmeth boots OpenWrt firmware images=2E Such an image is a FIT wr=
itten
>+directly to a partition of a block device, with no filesystem around it=
=2E The
>+FIT holds the kernel and the devicetree and usually also the root filesy=
stem,
>+as a loadable of type ``filesystem``=2E Linux maps that filesystem strai=
ght from
>+storage, so U-Boot has no need to copy it into memory=2E
>+
>+The image is read through :doc:`=2E=2E/imagemap`: only the FIT metadata =
and the
>+images U-Boot needs are read from the partition=2E

With the information presented here I would not know how to create a FIT i=
mage that can be used with the boot method=2E

Furthermore it is unclear to me why the kernel command line arguments need=
 to come from variable bootargs instead of adding them to the configuration=
=2E

Best regards

Heinrich




>+
>+Finding images
>+--------------
>+
>+The bootmeth looks at every partition of every block device which bootst=
d
>+scans=2E A partition provides a bootflow if it starts with a devicetree =
header
>+and the devicetree it describes passes ``fit_check_format()``=2E The par=
tition
>+label, where there is one, is shown as the file name of the bootflow::
>+
>+    =3D> bootflow scan
>+    =3D> bootflow list
>+    Showing all bootflows
>+    Seq  Method       State   Uclass    Part  Name                      =
Filename
>+    ---  -----------  ------  --------  ----  ------------------------  =
----------------
>+      0  openwrt      ready   mmc          3  mmc0=2Ebootdev=2Epart_3   =
    recovery
>+      1  openwrt      ready   mmc          4  mmc0=2Ebootdev=2Epart_4   =
    production
>+    ---  -----------  ------  --------  ----  ------------------------  =
----------------
>+    (2 bootflows, 2 valid)
>+
>+Bootflows are found in the order of the partitions=2E A FIT written to a=
 device
>+without a partition table is not found=2E
>+
>+The metadata of a FIT cannot be told apart from image data embedded in i=
t
>+before it has been read, so an image with embedded data is read in full =
during
>+the scan=2E Images with external data, as created by ``mkimage -E``, avo=
id that=2E
>+
>+Configuration
>+-------------
>+
>+The FIT configuration to boot is selected as ``bootm`` does for a FIT gi=
ven
>+without a configuration name: the best match for the compatible string o=
f
>+U-Boot's devicetree if ``CONFIG_FIT_BEST_MATCH`` is enabled, otherwise t=
he
>+default configuration of the FIT=2E
>+
>+Kernel command line
>+-------------------
>+
>+The kernel is given the value of ``bootargs``=2E If the configuration to=
 boot has
>+a loadable of type ``filesystem``, the root device is set in it for the =
boot,
>+replacing any ``root`` argument already there:
>+
>+``root=3D/dev/fit0 rootwait``
>+    for a plain filesystem image
>+
>+``root=3D/dev/dm-0 rootwait``
>+    for a filesystem image with a ``dm-verity`` node, if ``CONFIG_FIT_VE=
RITY``
>+    is enabled=2E ``bootm`` adds the matching ``dm-mod=2Ecreate`` and
>+    ``dm-mod=2Ewaitfor`` arguments, see :doc:`/usage/fit/dm-verity`=2E
>+
>+When such a boot attempt returns, ``bootargs`` is put back to what it wa=
s
>+before, so that the next attempt does not start with the root device of =
the
>+failed one=2E
>+
>+For an image without a filesystem, such as one booting from an initramfs=
,
>+``bootargs`` is used as it is=2E
>+
>+Booting
>+-------
>+
>+The bootflow is booted with ``bootm``=2E The kernel, the devicetree and =
any
>+loadables U-Boot handles are read from the partition, checked against th=
eir
>+hashes and signatures and loaded=2E A filesystem image with a ``dm-verit=
y`` node
>+is left on storage; its integrity is established by Linux=2E One without=
 is read
>+and checked like any other loadable=2E
>+
>+Use ``bootflow scan -b`` to boot the first image found and move on to th=
e next
>+one if that fails=2E
>+
>+The compatible string "u-boot,openwrt" is used for the driver=2E It is p=
resent
>+if ``CONFIG_BOOTMETH_OPENWRT`` is enabled=2E
>diff --git a/doc/develop/bootstd/overview=2Erst b/doc/develop/bootstd/ove=
rview=2Erst
>index 058a97a6915=2E=2Ec48829dae4b 100644
>--- a/doc/develop/bootstd/overview=2Erst
>+++ b/doc/develop/bootstd/overview=2Erst
>@@ -455,6 +455,7 @@ Bootmeth drivers are provided for booting from variou=
s media:
>    - EFI boot using boot manager
>    - :doc:`extlinux / syslinux <extlinux>` boot from a storage device
>    - :doc:`extlinux / syslinux <extlinux>` boot from a network (PXE)
>+   - :doc:`OpenWrt <openwrt>`: FIT firmware image in a partition
>    - :doc:`sandbox <sandbox>` used only for testing
>    - :doc:`RAUC distro <rauc>`: A/B system with RAUC from MMC
>    - :doc:`U-Boot scripts <script>` from disk, network or SPI flash
>diff --git a/doc/develop/imagemap=2Erst b/doc/develop/imagemap=2Erst
>index 66c0db9e8a8=2E=2E3bb1d3bb586 100644
>--- a/doc/develop/imagemap=2Erst
>+++ b/doc/develop/imagemap=2Erst
>@@ -109,6 +109,5 @@ The ``imagemap`` framework integrates with the boot p=
ipeline through
> 4=2E Before jumping to the OS, ``imagemap_cleanup()`` releases all
>    allocated resources=2E
>=20
>-The ``bootmeth_openwrt`` boot method will be the first in-tree consumer
>-of this framework, using it to boot OpenWrt-style FIT firmware images
>-stored directly on raw storage=2E
>+The OpenWrt boot method uses this framework to boot FIT firmware images
>+stored directly in a partition, see :doc:`bootstd/openwrt`=2E

